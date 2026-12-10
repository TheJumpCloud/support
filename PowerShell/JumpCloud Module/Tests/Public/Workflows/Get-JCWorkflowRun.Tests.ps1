Describe -Tag('JCWorkflow') 'Get-JCWorkflowRun 1.0' {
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

        # Create test workflow and invoke an execution run
        $script:testName = "Pester_WorkflowRun_$(Get-Random)"
        $script:testWorkflow = New-JCWorkflow -Name $script:testName -ExecutionRoleId $script:roleId -Dsl $script:dsl -Status 'active'
        $script:testWorkflow.id | Should -Not -BeNullOrEmpty
        $null = Invoke-JCWorkflow -Id $script:testWorkflow.id
        Start-Sleep -Seconds 3
    }

    AfterAll {
        if ($script:testWorkflow.id) {
            try {
                Remove-JCWorkflow -Id $script:testWorkflow.id -Force
            } catch { }
        }
    }

    It "Returns all workflow runs when no parameters are specified" {
        $runs = Get-JCWorkflowRun
        $runs | Should -Not -BeNullOrEmpty
    }

    It "Returns workflow runs by workflow ID" {
        $runs = Get-JCWorkflowRun -Id $script:testWorkflow.id
        $runs | Should -Not -BeNullOrEmpty
        $script:sampleRunId = @($runs)[0].id
    }

    It "Returns a specific workflow run by RunId" {
        $script:sampleRunId | Should -Not -BeNullOrEmpty
        $run = Get-JCWorkflowRun -RunId $script:sampleRunId
        $run | Should -Not -BeNullOrEmpty
        $run.id | Should -Be $script:sampleRunId
    }

    It "Returns workflow runs by workflow Name" {
        $runs = Get-JCWorkflowRun -Name $script:testName
        $runs | Should -Not -BeNullOrEmpty
    }

    It "Accepts workflow object via pipeline" {
        $runs = $script:testWorkflow | Get-JCWorkflowRun
        $runs | Should -Not -BeNullOrEmpty
    }

    It "Throws when workflow Name is invalid" {
        { Get-JCWorkflowRun -Name "NonExistentWorkflowName_99999" } | Should -Throw "*was not found*"
    }

    It "Throws when RunId is invalid" {
        { Get-JCWorkflowRun -RunId "invalid-run-id-99999" } | Should -Throw "*Failed to get workflow run*"
    }
}