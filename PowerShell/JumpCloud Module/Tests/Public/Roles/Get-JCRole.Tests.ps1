Describe -Tag('JCRole', 'JCWorkflow') 'Get-JCRole 1.0' {
    BeforeAll {
        Import-Module "$PSScriptRoot/../../../JumpCloud.psd1" -Force

        if ([string]::IsNullOrEmpty($global:JCAPIKEY) -and [string]::IsNullOrEmpty($env:JCAPIKEY)) {
            [void](Connect-JCOnline)
        } else {
            [void](Connect-JCOnline -JumpCloudAPIKey ($global:JCAPIKEY ?? $env:JCAPIKEY) -Force)
        }

        $script:allRoles = Get-JCRole
        if ($script:allRoles -and (@($script:allRoles).Count -gt 0)) {
            $script:sampleRole = @($script:allRoles)[0]
        }
    }

    It "Returns all administrator roles when no parameters are specified" {
        { Get-JCRole } | Should -Not -Throw
        $script:allRoles | Should -Not -BeNullOrEmpty
    }

   It "Returns a role by Name" {
        if ($script:sampleRole.name) {
            $role = Get-JCRole -Name $script:sampleRole.name
            $role | Should -Not -BeNullOrEmpty
            $role.name | Should -Be $script:sampleRole.name
        }
        else {
            Set-ItResult -Skipped -Because "No sample role available in test org"
        }
    }

    It "Returns a role by ID" {
        if ($script:sampleRole.id) {
            $result = Get-JCRole -Id $script:sampleRole.id
            $result | Should -Not -BeNullOrEmpty
            $result.id | Should -Be $script:sampleRole.id
        }
    }

    It "Accepts role object via pipeline" {
        if ($script:sampleRole.id) {
            $result = $script:sampleRole | Get-JCRole
            $result | Should -Not -BeNullOrEmpty
            $result.id | Should -Be $script:sampleRole.id
        }
    }

    It "Returns nothing when role Name is invalid and throws when ID is invalid" {
        Get-JCRole -Name "NonExistentRoleName_99999" | Should -BeNullOrEmpty
        { Get-JCRole -Id "invalid-role-id-99999" } | Should -Throw "*Failed to get role*"
    }
}