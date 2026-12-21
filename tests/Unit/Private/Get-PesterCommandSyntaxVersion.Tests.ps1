[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Get-PesterCommandSyntaxVersion' {
    Context 'When expecting Pester 5 syntax' {
        It 'Should return the correct Pester syntax version' {
            InModuleScope -ScriptBlock {
                $mockCommandAst = {
                    Should -BeExactly 'MockValue'
                }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                $result = Get-PesterCommandSyntaxVersion -CommandAst $mockCommandAst

                $result | Should-Be -Expected 5
            }
        }
    }

    Context 'When expecting Pester 6 syntax' {
        It 'Should return the correct Pester syntax version' {
            InModuleScope -ScriptBlock {
                $mockCommandAst = {
                    Should-Be 'MockValue'
                }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                $result = Get-PesterCommandSyntaxVersion -CommandAst $mockCommandAst

                $result | Should-Be -Expected 6
            }
        }
    }

    Context 'When expecting Pester 4 syntax' {
        It 'Should return the correct Pester syntax version for Assert-MockCalled' {
            InModuleScope -ScriptBlock {
                $mockCommandAst = {
                    Assert-MockCalled Get-Something -Times 1
                }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                $result = Get-PesterCommandSyntaxVersion -CommandAst $mockCommandAst

                $result | Should-Be -Expected 4
            }
        }
    }

    It 'Should return $null' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Should Be 'MockValue'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PesterCommandSyntaxVersion -CommandAst $mockCommandAst

            $result | Should-BeNull
        }
    }
}
