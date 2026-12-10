<#
.SYNOPSIS
Updates an existing JumpCloud workflow.
.DESCRIPTION
Set-JCWorkflow updates an existing workflow in the connected JumpCloud organization.
If optional parameters (like Dsl or ExecutionRole) are omitted, their existing values are preserved.
.EXAMPLE
PS C:\> Set-JCWorkflow -Id '673dd658ac4a0658c780f9ff' -Name "Updated Workflow Name"
.EXAMPLE
PS C:\> Get-JCWorkflow | Set-JCWorkflow -Status 'inactive' -WhatIf
.PARAMETER Id
The ID of the workflow to update.
.PARAMETER Name
The new name of the workflow.
.PARAMETER Description
The new description of the workflow.
.PARAMETER ExecutionRole
The Role ID or Role Name used to identify the workflow execution. Aliased to ExecutionRoleId, WorkflowRole, and role_id.
.PARAMETER Dsl
JSON or hashtable definition of the workflow DSL.
.PARAMETER Status
Status of the workflow. Valid values are 'active' or 'inactive'.
#>
function Set-JCWorkflow {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('workflow_id')]
        [System.String]
        $Id,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [System.String]
        $Name,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [Alias('ExecutionRoleId', 'WorkflowRole', 'role_id', 'execution_role_id')]
        [System.String]
        $ExecutionRole,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [System.Object]
        $Dsl,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [System.String]
        $Description,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [ValidateSet('active', 'inactive')]
        [System.String]
        $Status
    )

    begin {
        Write-Debug 'Verifying JCAPI Key'
        if ([System.String]::IsNullOrEmpty($JCAPIKEY)) {
            Connect-JCOnline
        }
    }

    process {
        # Validate that at least one updatable parameter was specified
        $updatableParams = @('Name', 'ExecutionRole', 'Dsl', 'Description', 'Status')
        $hasUpdate = $updatableParams | Where-Object { $PSBoundParameters.ContainsKey($_) }
        if (-not $hasUpdate) {
            throw "No update parameters specified. Please specify at least one property to update (e.g., -Name, -Status, -Dsl)."
        }

        try {
            # Read current workflow state to allow partial updates over PUT
            $current = Get-JCWorkflow -Id $Id

            $resolvedRoleId = $current.execution_role_id
            if ($PSBoundParameters.ContainsKey('ExecutionRole')) {
                if ($ExecutionRole -notmatch '^[0-9a-fA-F]{24}$') {
                    $role = Get-JCRole -Name $ExecutionRole
                    $resolvedRoleId = $role.id
                }
                else {
                    $resolvedRoleId = $ExecutionRole
                }
            }

            $URL = "$JCUrlBasePath/api/v2/workflows/$Id"
            Write-Debug $URL

            $body = @{
                name              = if ($PSBoundParameters.ContainsKey('Name')) { $Name } else { $current.name }
                description       = if ($PSBoundParameters.ContainsKey('Description')) { $Description } else { $current.description }
                execution_role_id = $resolvedRoleId
                dsl               = if ($PSBoundParameters.ContainsKey('Dsl')) { $Dsl } else { $current.dsl }
            }

            if ($PSBoundParameters.ContainsKey('Status')) {
                $body.Add('status', $Status)
            }
            elseif ($null -ne $current.status) {
                $body.Add('status', $current.status)
            }

            $jsonBody = $body | ConvertTo-Json -Depth 20 -Compress

            if ($PSCmdlet.ShouldProcess("Workflow '$Id' ($($current.name))", 'Update')) {
                return Invoke-JCApi -Method 'PUT' -Url $URL -Body $jsonBody
            }
        }
        catch {
            throw "Failed to update workflow '$Id': $_"
        }
    }
}