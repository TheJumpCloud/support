<#
.SYNOPSIS
Creates a new JumpCloud workflow.
.DESCRIPTION
New-JCWorkflow creates a new workflow in the connected JumpCloud organization.
.EXAMPLE
PS C:\> $dsl = @{ schedule = @{ on = @{ one = @{ with = @{ source = 'external' } } } }; do = @( @{ getSystemUsers = @{ call = 'jc_operation'; with = @{ operationId = 'getApiSystemusers'; queryParams = @{ limit = 10 } } } } ) }
PS C:\> New-JCWorkflow -Name "My Workflow" -ExecutionRole "Administrator" -Dsl $dsl

Creates a new workflow named "My Workflow" in 'inactive' status by default.
.EXAMPLE
PS C:\> New-JCWorkflow -Name "Active Sync" -ExecutionRoleId "64a2f2b1c456c7890def1234" -Dsl $dsl -Status 'active'

Creates and immediately activates a workflow using a specific role ID.
.PARAMETER Name
The name of the workflow.
.PARAMETER Description
The description of the workflow.
.PARAMETER ExecutionRole
The Role ID or Role Name used to identify the workflow execution. Aliased to ExecutionRoleId, WorkflowRole, and role_id.
.PARAMETER Dsl
JSON or hashtable definition of the workflow DSL.
.PARAMETER Status
Status of the workflow. Valid values are 'active' or 'inactive'. Default is 'inactive'.
#>
function New-JCWorkflow {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [System.String]
        $Name,

        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('ExecutionRoleId', 'WorkflowRole', 'role_id', 'execution_role_id')]
        [System.String]
        $ExecutionRole,

        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [System.Object]
        $Dsl,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [System.String]
        $Description,

        [Parameter(Mandatory = $false, ValueFromPipelineByPropertyName = $true)]
        [ValidateSet('active', 'inactive')]
        [System.String]
        $Status = 'inactive'
    )

    begin {
        Write-Debug 'Verifying JCAPI Key'
        if ([System.String]::IsNullOrEmpty($JCAPIKEY)) {
            Connect-JCOnline
        }
    }

    process {
        try {
            $resolvedRoleId = $ExecutionRole
            if ($ExecutionRole -notmatch '^[0-9a-fA-F]{24}$') {
                $role = Get-JCRole -Name $ExecutionRole
                $resolvedRoleId = $role.id
            }

            $URL = "$JCUrlBasePath/api/v2/workflows"
            Write-Debug $URL

            $body = @{
                name              = $Name
                execution_role_id = $resolvedRoleId
                dsl               = $Dsl
                status            = $Status
            }

            if ($PSBoundParameters.ContainsKey('Description')) {
                $body.Add('description', $Description)
            }

            $jsonBody = $body | ConvertTo-Json -Depth 20 -Compress

            return Invoke-JCApi -Method 'POST' -Url $URL -Body $jsonBody
        }
        catch {
            throw $_
        }
    }
}