Describe -Tag('JCWorkflow') 'Invoke-JCWorkflow 1.0' {
    BeforeAll {
        Import-Module "$PSScriptRoot/../../../JumpCloud.psd1" -Force

        if ([string]::IsNullOrEmpty($global:JCAPIKEY) -and [string]::IsNullOrEmpty($env:JCAPIKEY)) {
            [void](Connect-JCOnline)
        } else {
            [void](Connect-JCOnline -JumpCloudAPIKey ($global:JCAPIKEY ?? $env:JCAPIKEY) -Force)
        }

        $roles = Get-JCRole
        $roles | Should -Not -BeNullOrEmpty
        $script:roleId = @($roles)[0].id
        $script:roleId | Should -Not -BeNullOrEmpty

        $script:dsl = @{
            schedule = @{ on = @{ one = @{ with = @{ source = "external" } } } }
            do = @( @{ getSystemUsers = @{ call = "jc_operation"; with = @{ operationId = "getApiSystemusers"; queryParams = @{ limit = 10 } } } } )
        }

        # Create active test workflow to invoke
        $script:testName = "Pester_Invoke_$(Get-Random)"
        $script:testWorkflow = New-JCWorkflow -Name $script:testName -ExecutionRoleId $script:roleId -Dsl $script:dsl -Status 'active'
        $script:testWorkflow.id | Should -Not -BeNullOrEmpty
    }

    AfterAll {
        if ($script:testWorkflow.id) {
            try {
                Remove-JCWorkflow -Id $script:testWorkflow.id -Force
            } catch { }
        }
    }

    It "Invokes a workflow by ID" {
        $result = Invoke-JCWorkflow -Id $script:testWorkflow.id
        $result | Should -Not -BeNullOrEmpty
    }

    It "Invokes a workflow by Name" {
        $result = Invoke-JCWorkflow -Name $script:testName
        $result | Should -Not -BeNullOrEmpty
    }

    It "Accepts workflow object via pipeline" {
        $result = $script:testWorkflow | Invoke-JCWorkflow
        $result | Should -Not -BeNullOrEmpty
    }

    It "Supports -WhatIf parameter" {
        $result = Invoke-JCWorkflow -Id $script:testWorkflow.id -WhatIf
        $result | Should -BeNullOrEmpty
    }

    It "Throws with API error details when workflow is inactive" {
        $inactiveName = "Pester_Invoke_Inactive_$(Get-Random)"
        $inactiveWf = New-JCWorkflow -Name $inactiveName -ExecutionRoleId $script:roleId -Dsl $script:dsl
        try {
            { Invoke-JCWorkflow -Id $inactiveWf.id } | Should -Throw "*workflow is not active*"
        }
        finally {
            Remove-JCWorkflow -Id $inactiveWf.id -Force
        }
    }

    It "Throws when workflow ID or Name is invalid" {
        { Invoke-JCWorkflow -Id "invalid-id-99999" } | Should -Throw "*Failed to invoke workflow*"
        { Invoke-JCWorkflow -Name "NonExistentWorkflowName_99999" } | Should -Throw "*was not found*"
    }
}