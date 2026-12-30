[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Test-PesterCommandNegated' {
    It 'Should return the $†rue' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Should -Not -Throw 'MockErrorMessage'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Test-PesterCommandNegated -CommandAst $mockCommandAst

            $result | Should-BeTrue
        }
    }

    It 'Should return the $false' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Should -Throw 'MockErrorMessage'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Test-PesterCommandNegated -CommandAst $mockCommandAst

            $result | Should-BeFalse
        }
    }

    Context 'When the assertion is in the middle of a pipeline' {
        It 'Should inspect only the specified command for negation' {
            InModuleScope -ScriptBlock {
                $mockPipeline = { Get-Something | Should -Not -Throw | Out-Null }.Ast.EndBlock.Statements[0]

                Set-StrictMode -Version 1.0
                $result = Test-PesterCommandNegated -CommandAst $mockPipeline.PipelineElements[1]

                $result | Should-BeTrue
            }
        }
    }
}
