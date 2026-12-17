function Get-JCEndpointsWithoutOrgId {
    [CmdletBinding()]
    param ()

    Import-Module powershell-yaml -Force

    $swaggerSpecs = @(
        @{ Url = 'https://docs.jumpcloud.com/api/1.0/index.yaml'; BasePrefix = '/api' },
        @{ Url = 'https://docs.jumpcloud.com/api/2.0/index.yaml'; BasePrefix = '/api/v2' }
    )

    $excludedEndpoints = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)

    foreach ($spec in $swaggerSpecs) {
        $response = Invoke-WebRequest -Uri $spec.Url -Method 'Get' -UseBasicParsing
        $swagger = $response.Content | ConvertFrom-Yaml

        $globalParams = if ($swagger.parameters) { $swagger.parameters } elseif ($swagger.components.parameters) { $swagger.components.parameters } else { @{} }

        foreach ($pathKey in $swagger.paths.Keys) {
            $pathItem = $swagger.paths[$pathKey]
            $pathLevelParams = @($pathItem.parameters)
            $httpMethods = @('get', 'post', 'put', 'patch', 'delete')

            foreach ($method in $httpMethods) {
                if (-not $pathItem.Contains($method)) { continue }
                $operation = $pathItem[$method]
                $allParams = @($pathLevelParams) + @($operation.parameters)

                $acceptsXOrgId = $false
                foreach ($param in $allParams) {
                    if (-not $param) { continue }
                    $paramName = $param.name
                    if (-not $paramName -and $param.'$ref') {
                        $refKey = ($param.'$ref' -split '/')[-1]
                        $paramName = $globalParams[$refKey].name
                    }
                    if ($paramName -eq 'x-org-id') {
                        $acceptsXOrgId = $true
                        break
                    }
                }

                if (-not $acceptsXOrgId) {
                    $normalizedPath = $pathKey -replace '\{[^}]+\}', '*'
                    if (-not $normalizedPath.StartsWith('/api')) {
                        $normalizedPath = "$($spec.BasePrefix)$normalizedPath"
                    }
                    $excludedEndpoints.Add($normalizedPath) | Out-Null
                }
            }
        }
    }

    return ($excludedEndpoints | Sort-Object)
}