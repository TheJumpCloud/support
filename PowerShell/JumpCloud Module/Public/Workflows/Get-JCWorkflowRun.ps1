<#
.SYNOPSIS
Gets execution runs for JumpCloud workflows.
.DESCRIPTION
Get-JCWorkflowRun retrieves execution run history and status for all workflows, for a specific workflow filtered by ID or Name, or for a specific execution run by RunId.
.EXAMPLE
PS C:\> Get-JCWorkflowRun
.EXAMPLE
PS C:\> Get-JCWorkflowRun -Id '673dd658ac4a0658c780f9ff'
.EXAMPLE
PS C:\> Get-JCWorkflowRun -Name 'Daily User Sync'
.EXAMPLE
PS C:\> Get-JCWorkflowRun -RunId '673dd658ac4a0658c780fa11'
.PARAMETER Id
The Workflow ID to retrieve execution runs for.
.PARAMETER Name
The Name of the workflow to retrieve execution runs for.
.PARAMETER RunId
The specific Workflow Run ID to retrieve.
#>
function Get-JCWorkflowRun {
    [CmdletBinding(DefaultParameterSetName = 'All')]
    param (
        [Parameter(Mandatory = $true, ParameterSetName = 'ById', ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('workflow_id')]
        [System.String]
        $Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByName')]
        [System.String]
        $Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByRunId')]
        [Alias('run_id')]
        [System.String]
        $RunId
    )

    begin {
        Write-Debug 'Verifying JCAPI Key'
        if ([System.String]::IsNullOrEmpty($JCAPIKEY)) {
            Connect-JCOnline
        }
    }

    process {
        # Lookup Name outside of the main API try-catch block
        if ($PSCmdlet.ParameterSetName -eq 'ByName') {
            $workflow = Get-JCWorkflow -Name $Name
            if (-not $workflow) {
                throw "Workflow with Name '$Name' was not found."
            }
            if ((@($workflow).Count) -gt 1) {
                throw "Multiple workflows found with Name '$Name'. Use -Id instead."
            }
            $Id = $workflow.id
        }

        try {
            if ($PSCmdlet.ParameterSetName -eq 'ByRunId') {
                $URL = "$JCUrlBasePath/api/v2/workflows/runs/$RunId"
                Write-Debug $URL
                return Invoke-JCApi -Method 'GET' -Url $URL
            }
            elseif ($PSCmdlet.ParameterSetName -eq 'All') {
                $URL = "$JCUrlBasePath/api/v2/workflows/runs"
                Write-Debug $URL
                $rawRuns = Get-JCResults -Url $URL -Method 'GET' -Limit 100
                return @($rawRuns | ForEach-Object {
                    if ($null -ne $_.results) { $_.results } else { $_ }
                })
            }
            else {
                $URL = "$JCUrlBasePath/api/v2/workflows/runs?workflow_id=$Id"
                Write-Debug $URL
                $rawRuns = Get-JCResults -Url $URL -Method 'GET' -Limit 100
                return @($rawRuns | ForEach-Object {
                    if ($null -ne $_.results) { $_.results } else { $_ }
                })
            }
        }
        catch {
            $errorMessage = $_
            if ($PSCmdlet.ParameterSetName -eq 'ByRunId') {
                throw "Failed to get workflow run '$RunId'. Details: $errorMessage"
            }
            elseif ($PSCmdlet.ParameterSetName -ne 'All') {
                throw "Failed to get workflow runs for '$Id'. Details: $errorMessage"
            }
            else {
                throw "Failed to get workflow runs. Details: $errorMessage"
            }
        }
    }
}