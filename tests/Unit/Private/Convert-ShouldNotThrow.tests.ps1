[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Convert-ShouldNotThrow' {
    Context 'When converting Pester 5 syntax to Pester 6 syntax' {
        BeforeAll {
            InModuleScope -ScriptBlock {
                $PSDefaultParameterValues['Convert-ShouldNotThrow:Pester6'] = $true
            }
        }

        AfterAll {
            InModuleScope -ScriptBlock {
                $PSDefaultParameterValues.Remove('Convert-ShouldNotThrow:Pester6')
            }
        }

        Context 'When the tests are negated' {
            It 'Should convert `Should -Not -Throw -ExceptionType ([System.Exception]) -ErrorId ''MockErrorId'' -Because ''BecauseString'' -ExceptionMessage ''MockErrorMessage'' -ActualValue { Write-Error -Message ''MockErrorMessage'' -ErrorId ''MockErrorId'' -Category ''InvalidOperation'' -TargetObject ''MockTargetObject'' -ErrorAction ''Stop'' }` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -Not -Throw -Because 'BecauseString' -ExceptionType ([System.Exception]) -ErrorId 'MockErrorId' -ExceptionMessage 'MockErrorMessage' -ActualValue {
                            Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                        }
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive "`$null = & ({
                            Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                        })"
                }
            }

            It 'Should convert `{ Write-Error -Message ''MockErrorMessage'' -ErrorId ''MockErrorId'' -Category ''InvalidOperation'' -TargetObject ''MockTargetObject'' -ErrorAction ''Stop'' } | Should -Throw -Because ''BecauseString'' -ExceptionType ([System.Exception]) -ErrorId ''MockErrorId'' -ExpectedMessage ''MockErrorMessage''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        {
                            Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                        } | Should -Not -Throw -Because 'BecauseString' -ExceptionType ([System.Exception]) -ErrorId 'MockErrorId' -ExceptionMessage 'MockErrorMessage'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive "`$null = & ({
                            Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                        })"
                }
            }

            It 'Should convert `$scriptBlock | Should -Not -Throw` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        $scriptBlock = { throw 'mock error' }
                        $scriptBlock | Should -Not -Throw
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive '$null = & ($scriptBlock)'
                }
            }

            It 'Should convert `{ throw ''myMessage'' } | Should -Not -Throw -Because ''BecauseString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        { throw 'myMessage' } | Should -Not -Throw -Because 'BecauseString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive '$null = & ({ throw ''myMessage'' })'
                }
            }

            It 'Should convert `{ throw ''myMessage'' } | Should -Not -Throw -Because ''BecauseString'' -ExpectedMessage ''ExpectedString''` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        { throw 'myMessage' } |
                            Should -Not -Throw -Because 'BecauseString' -ExpectedMessage 'ExpectedString'
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive '$null = & ({ throw ''myMessage'' })'
                }
            }

            It 'Should convert `"throw ''five''" | ForEach-Object { [scriptblock]::Create($_) } | Should -Throw -Not` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        "throw 'five'" |
                            ForEach-Object { [scriptblock]::Create($_) } |
                                Should -Throw -Not
                    }.Ast.EndBlock.Statements[0].PipelineElements[-1]

                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5

                    # This need to have the blank space at the start of second and third row for it to match.
                    $result | Should-BeString -CaseSensitive '$null = & ("throw ''five''" |
                            ForEach-Object { [scriptblock]::Create($_) })'
                }
            }
        }

        Context 'When a command follows the negated assertion' {
            It 'Should discard only the output from the script block' {
                InModuleScope -ScriptBlock {
                    $mockCommandAst = {
                        Should -Not -Throw -ActualValue $action | Measure-Object
                    }.Ast.EndBlock.Statements[0].PipelineElements[0]

                    Set-StrictMode -Version 1.0
                    $result = Convert-ShouldNotThrow -CommandAst $mockCommandAst -Pester6

                    $result | Should-BeString -Expected '& ($action) > $null'
                }
            }
        }

        Context 'When the tests are affirming' {
            It 'Should convert `Should -Throw` correctly' {
                InModuleScope -ScriptBlock {
                    $mockCommandAstPester5 = {
                        Should -Throw
                    }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                    { Convert-ShouldNotThrow -CommandAst $mockCommandAstPester5 } | Should-Throw -ExceptionType ([System.Exception]) -ExceptionMessage 'Convert-ShouldNotThrow should not be called without a negation parameter. Call Convert-ShouldThrow instead.'
                }
            }
        }
    }
}
