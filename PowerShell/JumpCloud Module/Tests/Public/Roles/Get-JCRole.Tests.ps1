Describe -Tag('JCRole', 'JCWorkflow') 'Get-JCRole 1.0' {
    BeforeAll {
        Import-Module "$PSScriptRoot/../../../JumpCloud.psd1" -Force

        if ([string]::IsNullOrEmpty($global:JCAPIKEY) -and [string]::IsNullOrEmpty($env:JCAPIKEY)) {
            [void](Connect-JCOnline)
        } else {
            [void](Connect-JCOnline -JumpCloudAPIKey ($global:JCAPIKEY ?? $env:JCAPIKEY) -Force)
        }

        $script:allRoles = Get-JCRole
        $script:allRoles | Should -Not -BeNullOrEmpty
        $script:sampleRole = @($script:allRoles)[0]
        $script:sampleRole.id | Should -Not -BeNullOrEmpty
        $script:sampleRole.name | Should -Not -BeNullOrEmpty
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
        else {
            Set-ItResult -Skipped -Because "No sample role available in test org"
        }
    }

    It "Accepts role object via pipeline" {
        if ($script:sampleRole.id) {
            $result = $script:sampleRole | Get-JCRole
            $result | Should -Not -BeNullOrEmpty
            $result.id | Should -Be $script:sampleRole.id
        }
        else {
            Set-ItResult -Skipped -Because "No sample role available in test org"
        }
    }

    It "Throws when role Name is not found and when ID is invalid" {
        { Get-JCRole -Name "NonExistentRoleName_99999" } | Should -Throw "*was not found*"
        { Get-JCRole -Id "invalid-role-id-99999" } | Should -Throw "*Failed to get role*"
    }
}