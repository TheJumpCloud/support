<#
.SYNOPSIS
Returns JumpCloud workflows for the connected organization.
.DESCRIPTION
Get-JCWorkflow returns all workflows in the connected organization. Use the -Id parameter to return a single workflow from the GET endpoint. Use the -Name parameter to filter workflows using the API name filter.
.EXAMPLE
PS C:\> Get-JCWorkflow

Returns all workflows in the connected organization.
.EXAMPLE
PS C:\> Get-JCWorkflow -Id '673dd658ac4a0658c780f9ff'

Returns the workflow with the specified id.
.EXAMPLE
PS C:\> Get-JCWorkflow -Name 'Daily User Sync'

Returns the workflow matching the specified name.
.PARAMETER Id
The id of the workflow to return.
.PARAMETER Name
The name of the workflow to return.
#>
function Get-JCWorkflow {
    [CmdletBinding(DefaultParameterSetName = 'ByAll')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('workflow_id')]
        [System.String]
        $Id,

        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ByName')]
        [System.String]
        $Name
    )

    begin {
        Write-Debug 'Verifying JCAPI Key'
        if ([System.String]::IsNullOrEmpty($JCAPIKEY)) {
            Connect-JCOnline
        }

        [int]$limit = 100
        Write-Debug "Setting limit to $limit"

        $Parallel = $JCConfig.parallel.Calculated
    }

    process {
        try {
            switch ($PSCmdlet.ParameterSetName) {
                'ById' {
                    # Single GET endpoint by ID via Invoke-JCApi
                    $URL = "$JCUrlBasePath/api/v2/workflows/$Id"
                    Write-Debug $URL
                    return Invoke-JCApi -Method 'GET' -Url $URL
                }
                'ByName' {
                    # Use local filtering for names containing commas
                    # because the API interprets commas as filter separators.
                    if ($Name.Contains(',')) {
                        return Get-JCWorkflow -ErrorAction Stop | Where-Object { $_.name -ceq $Name }
                    }

                    # Paginated LIST endpoint with API name filter
                    $encodedName = [System.Uri]::EscapeDataString($Name)
                    $URL = "$JCUrlBasePath/api/v2/workflows?filter=name:eq:$encodedName"
                    Write-Debug $URL

                    if ($Parallel) {
                        return Get-JCResults -URL $URL -method 'GET' -limit $limit -parallel $true
                    } else {
                        return Get-JCResults -URL $URL -method 'GET' -limit $limit
                    }
                }
                default {
                    # Paginated LIST endpoint via Get-JCResults
                    $URL = "$JCUrlBasePath/api/v2/workflows"
                    Write-Debug $URL

                    if ($Parallel) {
                        return Get-JCResults -URL $URL -method 'GET' -limit $limit -parallel $true
                    } else {
                        return Get-JCResults -URL $URL -method 'GET' -limit $limit
                    }
                }
            }
        } catch {
            throw $_
        }
    }
}