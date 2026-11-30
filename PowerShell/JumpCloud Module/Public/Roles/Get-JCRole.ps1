<#
.SYNOPSIS
Gets JumpCloud administrator roles.
.DESCRIPTION
Get-JCRole retrieves available administrator roles in JumpCloud, which can be used to inspect role permissions or obtain the execution_role_id required for JumpCloud Workflows.
.EXAMPLE
PS C:\> Get-JCRole
.EXAMPLE
PS C:\> Get-JCRole -Name 'Administrator'
.EXAMPLE
PS C:\> Get-JCRole -Id '64f8a123b456c7890def1234'
.PARAMETER Id
The ID of the administrator role to retrieve.
.PARAMETER Name
The Name of the administrator role to retrieve.
#>
function Get-JCRole {
    [CmdletBinding(DefaultParameterSetName = 'All')]
    param (
        [Parameter(Mandatory = $true, ParameterSetName = 'ById', ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('role_id', 'execution_role_id')]
        [System.String]
        $Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByName')]
        [System.String]
        $Name
    )

    begin {
        Write-Debug 'Verifying JCAPI Key'
        if ([System.String]::IsNullOrEmpty($JCAPIKEY)) {
            Connect-JCOnline
        }
    }

    process {
        try {
            if ($PSCmdlet.ParameterSetName -eq 'ById') {
                $URL = "$JCUrlBasePath/api/v2/roles/$Id"
                Write-Debug $URL
                return Invoke-JCApi -Method 'GET' -Url $URL
            }

            $URL = "$JCUrlBasePath/api/v2/roles"
            Write-Debug $URL
            $response = Invoke-JCApi -Method 'GET' -Url $URL

            $roles = if ($null -ne $response.results) { $response.results } else { $response }
            if ($null -eq $roles) {
                $roles = @()
            }

            if ($PSCmdlet.ParameterSetName -eq 'ByName') {
                $matched = @($roles) | Where-Object { $_.name -eq $Name }
                if (-not $matched -or $matched.Count -eq 0) {
                    throw "Role with Name '$Name' was not found."
                }
                if ($matched.Count -gt 1) {
                    throw "Multiple roles found with Name '$Name'. Use -Id instead."
                }
                return $matched[0]
            }

            return $roles
        }
        catch {
            $errorMessage = $_.Exception.Message
            if ($PSCmdlet.ParameterSetName -eq 'ById') {
                throw "Failed to get role for '$Id'. Details: $errorMessage"
            } elseif ($PSCmdlet.ParameterSetName -eq 'ByName') {
                throw "Failed to get role with Name '$Name'. Details: $errorMessage"
            } else {
                throw "Failed to get roles. Details: $errorMessage"
            }
        }
    }
}