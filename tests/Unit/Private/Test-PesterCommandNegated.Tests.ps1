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

    It 'Should return the $true when the command is part of a pipeline' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Get-Something |
                    Get-ScriptBlock |
                        Should -Not -Throw 'MockErrorMessage'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Test-PesterCommandNegated -CommandAst $mockCommandAst

            $result | Should-BeTrue
        }
    }
}
