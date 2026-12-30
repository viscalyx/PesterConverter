[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Convert-ShouldBeOfType' {
    Context 'When converting Pester 5 syntax to Pester 6 syntax' {
        BeforeAll {
            InModuleScope -ScriptBlock {
                $PSDefaultParameterValues['Convert-ShouldBeOfType:Pester6'] = $true
            }
        }

        AfterAll {
            InModuleScope -ScriptBlock {
                $PSDefaultParameterValues.Remove('Convert-ShouldBeOfType:Pester6')
            }
        }

        Context 'When the tests are affirming' {
            It 'Should convert `Should -BeOfType ''System.String''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType 'System.String'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ''System.String'''
                }
            }

            It 'Should convert `Should -BeOfType [System.String]` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType [System.String]
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String])'
                }
            }

            It 'Should convert `Should -BeOfType [System.String] ''BecauseString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType [System.String] 'BecauseString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) -Because ''BecauseString'''
                }
            }


            It 'Should convert `Should -ActualValue ''AnyString'' [System.String] -BeOfType ''BecauseString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -ActualValue 'AnyString' [System.String] -BeOfType 'BecauseString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) -Actual ''AnyString'' -Because ''BecauseString'''
                }
            }

            It 'Should convert `Should -ActualValue ''AnyString'' [System.String] -BeOfType -Because ''BecauseString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -ActualValue 'AnyString' [System.String] -BeOfType 'BecauseString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) -Actual ''AnyString'' -Because ''BecauseString'''
                }
            }

            It 'Should convert `Should -ActualValue ''AnyString'' -ExpectedType [System.String] -BeOfType -Because ''BecauseString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -ActualValue 'AnyString' -ExpectedType [System.String] -BeOfType -Because 'BecauseString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType -Actual ''AnyString'' -Because ''BecauseString'' -Expected ([System.String])'
                }
            }

            It 'Should convert `Should -BeOfType [System.String] -ActualValue ''AnyString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType [System.String] -ActualValue 'AnyString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) -Actual ''AnyString'''
                }
            }

            It 'Should convert `Should -ExpectedType [System.String] -ActualValue ''AnyString'' -BeOfType` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -ExpectedType [System.String] -ActualValue 'AnyString' -BeOfType
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType -Actual ''AnyString'' -Expected ([System.String])'
                }
            }

            It 'Should convert `Should -Not:$false -ExpectedType [System.String] -ActualValue ''AnyString'' -BeOfType` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -Not:$false -ExpectedType [System.String] -ActualValue 'AnyString' -BeOfType
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType -Actual ''AnyString'' -Expected ([System.String])'
                }
            }

            It 'Should convert `Should -BeOfType (Get-Something)` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        function Get-Something { return ([System.String]) }
                        'AnyString' | Should -BeOfType (Get-Something)
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-HaveType (Get-Something)'
                }
            }
        }

        Context 'When a variable is piped into a negated type assertion' {
            It 'Should pass the variable as an argument and preserve the reason' {
                InModuleScope -ScriptBlock {
                    $mockCommandAst = {
                        $result | Should -Not -BeOfType 'PSCustomObject' -Because 'check the result'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    Set-StrictMode -Version 1.0
                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAst -PipelineInput '$result'

                    $result | Should-BeString -CaseSensitive 'Should-NotHaveType ''PSCustomObject'' -Actual $result -Because ''check the result'''
                }
            }
        }

        Context 'When the tests are negated' {
            It 'Should convert `Should -Not -Be 1` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -Not -BeOfType [System.String]
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-NotHaveType ([System.String])'
                }
            }

            It 'Should convert `Should -BeOfType [System.String] -Not` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType [System.String] -Not
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-NotHaveType ([System.String])'
                }
            }

            It 'Should convert `Should -Not -BeOfType $anyValue` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -Not -BeOfType $anyValue
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5

                    $result | Should-BeString -CaseSensitive 'Should-NotHaveType $anyValue'
                }
            }
        }

        Context 'When tests should always use named parameters' {
            It 'Should convert `Should -BeOfType [System.String] ''BecauseString'' -ActualValue ''AnyString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -BeOfType [System.String] 'BecauseString' -ActualValue 'AnyString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5 -UseNamedParameters

                    $result | Should-BeString -CaseSensitive 'Should-HaveType -Actual ''AnyString'' -Because ''BecauseString'' -Expected ([System.String])'
                }
            }
        }

        Context 'When alias operator name is used' {
            It 'Should convert `Should -HaveType [System.String] -ActualValue ''AnyString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -HaveType [System.String] -ActualValue 'AnyString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5 -UseNamedParameters

                    $result | Should-BeString -CaseSensitive 'Should-HaveType -Actual ''AnyString'' -Expected ([System.String])'
                }
            }
        }

        Context 'When tests should always use positional parameters' {
            Context 'When the tests are affirming' {
                It 'Should convert `Should -BeOfType -ExpectedType ([System.String]) -ActualValue ''AnyString''` correctly' {
                    InModuleScope -ScriptBlock {
                        $mockCommandAstPester5 = {
                            Should -BeOfType -ExpectedType ([System.String]) -ActualValue 'AnyString'
                        }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                        $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5 -UsePositionalParameters

                        $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) ''AnyString'''
                    }
                }

                It 'Should convert `Should -BeOfType -ExpectedType ([System.String]) -ActualValue ''AnyString'' -Because ''BecauseString''` correctly' {
                    InModuleScope -ScriptBlock {
                        $mockCommandAstPester5 = {
                            Should -BeOfType -ExpectedType ([System.String]) -ActualValue 'AnyString'
                        }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                        $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5 -UsePositionalParameters

                        $result | Should-BeString -CaseSensitive 'Should-HaveType ([System.String]) ''AnyString'''
                    }
                }
            }

            Context 'When the tests are negated' {
                It 'Should convert `Should -BeOfType -ExpectedType ([System.String]) -Not -ActualValue ''AnyString'' -Because ''BecauseString''` correctly' {
                    InModuleScope -ScriptBlock {
                        $mockCommandAstPester5 = {
                            Should -BeOfType -ExpectedType ([System.String]) -Not -ActualValue 'AnyString' -Because 'BecauseString'
                        }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                        $result = Convert-ShouldBeOfType -CommandAst $mockCommandAstPester5 -UsePositionalParameters

                        $result | Should-BeString -CaseSensitive 'Should-NotHaveType ([System.String]) ''AnyString'' -Because ''BecauseString'''
                    }
                }
            }
        }
    }
}
