[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Convert-PesterSyntax' {
    BeforeAll {
        InModuleScope -ScriptBlock {
            # Save current ProgressPreference and then set it to SilentlyContinue
            $script:originalProgressPreference = $ProgressPreference
            $script:ProgressPreference = 'SilentlyContinue'
        }
    }

    AfterAll {
        InModuleScope -ScriptBlock {
            # Restore the original ProgressPreference
            $script:ProgressPreference = $script:originalProgressPreference
        }
    }

    Context 'When converting v5 to v6' {
        Context 'When converting Should -Be' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should -Be $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should-Be $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should-Be -Because 'BecauseString' -Expected $true
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should-Be $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeExactly' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeExactly' {
                        It 'Should -BeExactly' {
                            $true | Should -BeExactly $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeExactly' {
                        It 'Should -BeExactly' {
                            $true | Should-BeString -CaseSensitive $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeExactly' {
                        It 'Should -BeExactly' {
                            $true | Should-BeString -CaseSensitive -Because 'BecauseString' -Expected $true
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeExactly' {
                        It 'Should -BeExactly' {
                            $true | Should-BeString -CaseSensitive $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeFalse' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeFalse' {
                        It 'Should -BeFalse' {
                            $true | Should -BeFalse -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeFalse' {
                        It 'Should -BeFalse' {
                            $true | Should-BeFalse -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeFalse' {
                        It 'Should -BeFalse' {
                            $true | Should-BeFalse -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeFalse' {
                        It 'Should -BeFalse' {
                            $true | Should-BeFalse -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeTrue' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeTrue' {
                        It 'Should -BeTrue' {
                            $true | Should -BeTrue -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeTrue' {
                        It 'Should -BeTrue' {
                            $true | Should-BeTrue -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeTrue' {
                        It 'Should -BeTrue' {
                            $true | Should-BeTrue -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeTrue' {
                        It 'Should -BeTrue' {
                            $true | Should-BeTrue -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeNullOrEmpty' {
            BeforeAll {
                $mockAstExtentText = {

                    Describe 'Should -BeNullOrEmpty' {
                        It 'Should -BeNullOrEmpty' {
                            'ActualValue' | Should -BeNullOrEmpty -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeNullOrEmpty' {
                        It 'Should -BeNullOrEmpty' {
                            'ActualValue' | Should-BeFalsy -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeNullOrEmpty' {
                        It 'Should -BeNullOrEmpty' {
                            'ActualValue' | Should-BeFalsy -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeNullOrEmpty' {
                        It 'Should -BeNullOrEmpty' {
                            'ActualValue' | Should-BeFalsy -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeOfType' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeOfType' {
                        It 'Should -BeOfType' {
                            $actualValue | Should -BeOfType [System.String] -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeOfType' {
                        It 'Should -BeOfType' {
                            Should-HaveType ([System.String]) -Actual $($actualValue) -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeOfType' {
                        It 'Should -BeOfType' {
                            Should-HaveType -Actual $($actualValue) -Because 'BecauseString' -Expected ([System.String])
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeOfType' {
                        It 'Should -BeOfType' {
                            Should-HaveType ([System.String]) $($actualValue) -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When a type assertion is in the middle of a pipeline' {
            It 'Should group the upstream commands and keep the downstream command' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Pipeline.Tests.ps1'
                $mockInput = 'Get-Item . | Select-Object -First 1 | Should -BeOfType [string] | Out-Null'
                Set-Content -Path $mockPath -Value $mockInput -Encoding 'utf8'

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = 'Should-HaveType ([string]) -Actual (Get-Item . | Select-Object -First 1) | Out-Null'
                $result | Should-BeString -CaseSensitive -Expected $expected -TrimWhitespace
            }
        }

        Context 'When a negated type assertion precedes another command' {
            It 'Should keep the negation on the assertion' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Negation.Tests.ps1'
                Set-Content -Path $mockPath -Value '2 | Should -Not -BeOfType [string] | Out-Null' -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $result | Should-BeString -CaseSensitive 'Should-NotHaveType ([string]) -Actual (2) | Out-Null'
            }
        }

        Context 'When a comment separates the input and the type assertion' {
            It 'Should keep the comment and indentation above the assertion' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Comment.Tests.ps1'
                $mockInput = @'
    $result | # Verify the returned object
        Should -BeOfType [string]
'@
                Set-Content -Path $mockPath -Value $mockInput -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = @'
    # Verify the returned object
    Should-HaveType ([string]) -Actual $($result)
'@
                $result | Should-BeString -CaseSensitive $expected
            }
        }

        Context 'When a comment separates a returned value and its type assertion' {
            BeforeDiscovery {
                $returnComments = @(
                    @{
                        Kind      = 'block'
                        Comment   = '<# Verify type #>'
                        Separator = ' '
                    }
                    @{
                        Kind      = 'line'
                        Comment   = '# Verify type'
                        Separator = [System.Environment]::NewLine
                    }
                )
            }

            It 'Should move the <Kind> comment above the entire return statement' -ForEach $returnComments {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Return.Tests.ps1'
                $mockInput = '    return $result | ' + $Comment + $Separator + 'Should -BeOfType [string]'
                Set-Content -Path $mockPath -Value $mockInput -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = '    ' + $Comment + [System.Environment]::NewLine +
                    '    return Should-HaveType ([string]) -Actual $($result)'
                $result | Should-BeString -CaseSensitive $expected
            }
        }

        Context 'When a single item is piped from an array without a unary comma' {
            It 'Should check the type of the item in Pester 6' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'SingleItem.Tests.ps1'
                Set-Content -Path $mockPath -Value {
                    Describe 'Single item' {
                        It 'Should accept an integer' {
                            @(1) | Should -BeOfType [int]
                        }

                        It 'Should reject an integer' {
                            $items = @(1)
                            $items | Should -Not -BeOfType [int]
                        }
                    }
                }

                Convert-PesterSyntax -Path $mockPath -Pester6 -Force
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockPath -Output None -PassThru

                $result.Tests[0].Result | Should-Be -Expected 'Passed'
                $result.Tests[1].Result | Should-Be -Expected 'Failed'
                $result.Tests[1].ErrorRecord[0].Exception.Message | Should-MatchString -Expected '\[int\] 1'
            }
        }

        Context 'When a unary comma protects a typed array from enumeration' {
            BeforeDiscovery {
                $arrayCases = foreach ($initializer in @('@()', "'a'", "'a', 'b'"))
                {
                    foreach ($expression in @(', $result', '(, $result)'))
                    {
                        @{
                            Initializer = $initializer
                            Expression  = $expression
                        }
                    }
                }
            }

            It 'Should pass the original array for <Expression> initialized with <Initializer>' -ForEach $arrayCases {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Array.Tests.ps1'
                $declaration = '[string[]] $result = ' + $Initializer + [System.Environment]::NewLine
                $mockInput = $declaration + $Expression + ' | Should -BeOfType [string[]]'
                Set-Content -Path $mockPath -Value $mockInput -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = $declaration + 'Should-HaveType ([string[]]) -Actual $result'
                $result | Should-BeString -CaseSensitive $expected
            }
        }

        Context 'When the input and assertion redirect output' {
            It 'Should keep each redirection on its original command' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Redirection.Tests.ps1'
                $mockInput = '$value > input.txt | Should -BeOfType [string] > assertion.txt'
                Set-Content -Path $mockPath -Value $mockInput -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = 'Should-HaveType ([string]) -Actual ($value > input.txt) > assertion.txt'
                $result | Should-BeString -CaseSensitive $expected
            }
        }

        Context 'When the expected type expression changes the input variable' {
            It 'Should evaluate the input first even in positional mode' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Order.Tests.ps1'
                $mockInput = '$result | Should -BeOfType $([void]($result = 1); [string])'
                Set-Content -Path $mockPath -Value $mockInput -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru -UsePositionalParameters

                $expected = 'Should-HaveType -Actual $($result) -Expected $([void]($result = 1); [string])'
                $result | Should-BeString -CaseSensitive $expected
            }
        }

        Context 'When the input to a type assertion contains another assertion' {
            It 'Should convert both assertions without a trailing newline' {
                $mockPath = Join-Path -Path $TestDrive -ChildPath 'Nested.Tests.ps1'
                $mockInput = '{ 1 | Should -Be 1 } | Should -BeOfType [scriptblock]'
                Set-Content -Path $mockPath -Value $mockInput -Encoding 'utf8' -NoNewline

                $result = Convert-PesterSyntax -Path $mockPath -PassThru

                $expected = 'Should-HaveType ([scriptblock]) -Actual ({ 1 | Should-Be 1 })'
                $result | Should-BeString -CaseSensitive -Expected $expected
            }
        }

        Context 'When converting Should -Contain' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Contain' {
                        It 'Should -Contain' {
                            @('a','b') | Should -Contain 'a' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -Contain' {
                        It 'Should -Contain' {
                            @('a','b') | Should-ContainCollection 'a' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Contain' {
                        It 'Should -Contain' {
                            @('a','b') | Should-ContainCollection -Because 'BecauseString' -Expected 'a'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Contain' {
                        It 'Should -Contain' {
                            @('a','b') | Should-ContainCollection 'a' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -Match' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Match' {
                        It 'Should -Match' {
                            '[Value]' | Should -Match '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -Match' {
                        It 'Should -Match' {
                            '[Value]' | Should-MatchString '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Match' {
                        It 'Should -Match' {
                            '[Value]' | Should-MatchString -Because 'BecauseString' -Expected '^\[.+\]$'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Match' {
                        It 'Should -Match' {
                            '[Value]' | Should-MatchString '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -MatchExactly' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -MatchExactly' {
                        It 'Should -MatchExactly' {
                            '[Value]' | Should -MatchExactly '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -MatchExactly' {
                        It 'Should -MatchExactly' {
                            '[Value]' | Should-MatchString -CaseSensitive '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -MatchExactly' {
                        It 'Should -MatchExactly' {
                            '[Value]' | Should-MatchString -CaseSensitive -Because 'BecauseString' -Expected '^\[.+\]$'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -MatchExactly' {
                        It 'Should -MatchExactly' {
                            '[Value]' | Should-MatchString -CaseSensitive '^\[.+\]$' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -Not -Throw' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Not -Throw' {
                        It 'Should -Not -Throw' {
                            {
                                throw
                            } | Should -Not -Throw -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Not -Throw' {
                        It 'Should -Not -Throw' {
                            $null = & ({
                                throw
                            })
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Not -Throw' {
                        It 'Should -Not -Throw' {
                            $null = & ({
                                throw
                            })
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Not -Throw' {
                        It 'Should -Not -Throw' {
                            $null = & ({
                                throw
                            })
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When a command follows Should -Not -Throw' {
            It 'Should run the block once and preserve the next command and its output' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'NoThrow.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value {
                    Describe 'No exception' {
                        It 'Should count only the output from the assertion' {
                            $counter = @{ Calls = 0 }
                            { $counter.Calls++; 42 } | Should -Not -Throw | Measure-Object
                            $counter.Calls
                        }
                    }
                }

                Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -Force
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockScriptFilePath -Output None -PassThru

                $result.Tests[0].Result | Should-Be -Expected 'Passed'
                $result.Tests[0].StandardOutput.Count | Should-Be -Expected 2
                $result.Tests[0].StandardOutput[0].Count | Should-Be -Expected 0
                $result.Tests[0].StandardOutput[1] | Should-Be -Expected 1
            }

            It 'Should propagate the exception and keep Out-Null' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'NoThrow.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value {
                    Describe 'Exception' {
                        It 'Should fail with the original exception' {
                            { throw 'sample' } | Should -Not -Throw | Out-Null
                        }
                    }
                }

                Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -Force
                $convertedScript = Get-Content -Path $mockScriptFilePath -Raw
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockScriptFilePath -Output None -PassThru

                $convertedScript | Should-MatchString -Expected '\| Out-Null'
                $result.Tests[0].Result | Should-Be -Expected 'Failed'
                $result.Tests[0].ErrorRecord[0].Exception.Message | Should-BeString -Expected 'sample'
            }
        }

        Context 'When converting Should -Throw' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Throw' {
                        It 'Should -Throw' {
                            {
                                throw
                            } | Should -Throw 'ExpectedMessage' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Throw' {
                        It 'Should -Throw' {
                            $null = {
                                throw
                            } | Should-Throw 'ExpectedMessage' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Throw' {
                        It 'Should -Throw' {
                            $null = {
                                throw
                            } | Should-Throw -Because 'BecauseString' -ExceptionMessage 'ExpectedMessage'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Throw' {
                        It 'Should -Throw' {
                            $null = {
                                throw
                            } | Should-Throw 'ExpectedMessage' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        BeforeDiscovery {
            $throwCases = @(
                @{
                    Scenario  = 'piped input'
                    Assertion = { { throw 'sample' } | Should -Throw }
                }
                @{
                    Scenario  = 'a standalone subexpression'
                    Assertion = { $({ throw 'sample' } | Should -Throw) }
                }
                @{
                    Scenario  = 'a standalone array expression'
                    Assertion = { @({ throw 'sample' } | Should -Throw) }
                }
                @{
                    Scenario  = 'a captured subexpression'
                    Assertion = {
                        $captured = $({ throw 'sample' } | Should -Throw)
                        $captured.Exception.Message | Should -Be 'sample'
                    }
                }
                @{
                    Scenario  = 'a captured array expression'
                    Assertion = {
                        $captured = @({ throw 'sample' } | Should -Throw)
                        $captured[0].Exception.Message | Should -Be 'sample'
                    }
                }
                @{
                    Scenario  = 'a direct assignment from a try block'
                    Assertion = {
                        $captured = try
                        {
                            { throw 'sample' } | Should -Throw
                        }
                        catch
                        {
                            throw
                        }

                        $captured.Exception.Message | Should -Be 'sample'
                    }
                }
                @{
                    Scenario  = 'an uncaptured conditional inside an assigned script block'
                    Assertion = {
                        $check = {
                            if ($true)
                            {
                                { throw 'sample' } | Should -Throw
                            }
                        }

                        & $check
                    }
                }
                @{
                    Scenario  = 'a multiline pipeline with an expected message'
                    Assertion = {
                        { throw 'sample' } |
                            Should -Throw -ExpectedMessage 'sample'
                    }
                }
                @{
                    Scenario  = 'an explicit actual value'
                    Assertion = { Should -Throw -ActualValue { throw 'sample' } }
                }
                @{
                    Scenario  = 'a parenthesized pipeline inside a conditional block'
                    Assertion = {
                        if ($true)
                        {
                            ({ throw 'sample' } | Should -Throw)
                        }
                    }
                }
                @{
                    Scenario  = 'an explicitly disabled pass-through switch'
                    Assertion = { { throw 'sample' } | Should -Throw -PassThru:$false }
                }
                @{
                    Scenario  = 'a parenthesized false switch value'
                    Assertion = { { throw 'sample' } | Should -Throw -PassThru:($false) }
                }
                @{
                    Scenario  = 'a captured error record used by a later assertion'
                    Assertion = {
                        $record = { throw 'sample' } | Should -Throw -PassThru
                        $record.Exception.Message | Should -Be 'sample'
                    }
                }
            )
        }

        Context 'When converting Should -Throw with <Scenario>' -ForEach $throwCases {
            It 'Should pass without returning an error record in Pester 6' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                $mockScript = "Describe 'Should -Throw' { It 'Should check the exception' { $Assertion } }"
                Set-Content -Path $mockScriptFilePath -Value $mockScript

                Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -Force
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockScriptFilePath -Output None -PassThru

                $result.Tests[0].Result | Should-Be -Expected 'Passed'
                $result.Tests[0].StandardOutput.Count | Should-Be -Expected 0
            }
        }

        Context 'When converting Should -Throw with an uncaptured -PassThru assertion' {
            It 'Should return one error record in Pester 6' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value {
                    Describe 'Should -Throw' {
                        It 'Should return the error record' {
                            { throw 'sample' } | Should -Throw -PassThru
                        }
                    }
                }

                Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -Force
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockScriptFilePath -Output None -PassThru

                $result.Tests[0].Result | Should-Be -Expected 'Passed'
                $result.Tests[0].StandardOutput.Count | Should-Be -Expected 1
                $result.Tests[0].StandardOutput | Should-HaveType -Expected ([System.Management.Automation.ErrorRecord])
            }
        }

        Context 'When converting Should -Throw with a mismatched exception message' {
            It 'Should fail the converted test in Pester 6' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value {
                    Describe 'Should -Throw' {
                        It 'Should check the exception message' {
                            { throw 'sample' } | Should -Throw -ExpectedMessage 'different'
                        }
                    }
                }

                Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -Force
                $PesterPreference = New-PesterConfiguration
                $result = Invoke-Pester -Path $mockScriptFilePath -Output None -PassThru

                $result.Tests[0].Result | Should-Be -Expected 'Failed'
                $result.Tests[0].ErrorRecord[0].Exception.Message | Should-MatchString -Expected 'different'
            }
        }

        Context 'When a standalone array contains other output beside Should -Throw' {
            It 'Should assign only the assertion pipeline to null' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                $mockScript = {
                    @(
                        'keep'
                        $action | Should -Throw
                    )
                }
                $expected = {
                    @(
                        'keep'
                        $null = $action | Should-Throw
                    )
                }

                Set-Content -Path $mockScriptFilePath -Value $mockScript

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -PassThru

                $result | Should-BeString -Expected $expected.ToString() -TrimWhitespace
            }
        }

        Context 'When another command consumes the Should -Throw output' {
            It 'Should keep the downstream pipeline intact' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value '{ throw "sample" } | Should -Throw | Out-Null'

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -PassThru

                $result | Should-BeString -Expected '{ throw "sample" } | Should-Throw | Out-Null' -TrimWhitespace
            }
        }

        Context 'When a Should -Throw pipeline already has an assignment' {
            It 'Should keep the existing null assignment exactly once' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                Set-Content -Path $mockScriptFilePath -Value '$null = { throw "sample" } | Should -Throw'

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -PassThru

                $result | Should-BeString -Expected '$null = { throw "sample" } | Should-Throw' -TrimWhitespace
            }
        }

        Context 'When the input to Should -Throw contains another assertion' {
            It 'Should convert both assertions and discard the outer error record' {
                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Throw.Tests.ps1'
                $mockScript = {
                    {
                        1 | Should -Be 1
                        throw 'sample'
                    } | Should -Throw
                }
                $expected = {
                    $null = {
                        1 | Should-Be 1
                        throw 'sample'
                    } | Should-Throw
                }

                Set-Content -Path $mockScriptFilePath -Value $mockScript

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -Pester6 -PassThru

                $result | Should-BeString -Expected $expected.ToString() -TrimWhitespace
            }
        }

        Context 'When converting Should -BeGreaterThan' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeGreaterThan' {
                        It 'Should -BeGreaterThan' {
                            3 | Should -BeGreaterThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeGreaterThan' {
                        It 'Should -BeGreaterThan' {
                            3 | Should-BeGreaterThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeGreaterThan' {
                        It 'Should -BeGreaterThan' {
                            3 | Should-BeGreaterThan -Because 'BecauseString' -Expected 2
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeGreaterThan' {
                        It 'Should -BeGreaterThan' {
                            3 | Should-BeGreaterThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeLessThan' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeLessThan' {
                        It 'Should -BeLessThan' {
                            3 | Should -BeLessThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeLessThan' {
                        It 'Should -BeLessThan' {
                            3 | Should-BeLessThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLessThan' {
                        It 'Should -BeLessThan' {
                            3 | Should-BeLessThan -Because 'BecauseString' -Expected 2
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLessThan' {
                        It 'Should -BeLessThan' {
                            3 | Should-BeLessThan 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeGreaterOrEqual' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeGreaterOrEqual' {
                        It 'Should -BeGreaterOrEqual' {
                            3 | Should -BeGreaterOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeGreaterOrEqual' {
                        It 'Should -BeGreaterOrEqual' {
                            3 | Should-BeGreaterThanOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeGreaterOrEqual' {
                        It 'Should -BeGreaterOrEqual' {
                            3 | Should-BeGreaterThanOrEqual -Because 'BecauseString' -Expected 2
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeGreaterOrEqual' {
                        It 'Should -BeGreaterOrEqual' {
                            3 | Should-BeGreaterThanOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeLessOrEqual' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeLessOrEqual' {
                        It 'Should -BeLessOrEqual' {
                            3 | Should -BeLessOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeLessOrEqual' {
                        It 'Should -BeLessOrEqual' {
                            3 | Should-BeLessThanOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLessOrEqual' {
                        It 'Should -BeLessOrEqual' {
                            3 | Should-BeLessThanOrEqual -Because 'BecauseString' -Expected 2
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLessOrEqual' {
                        It 'Should -BeLessOrEqual' {
                            3 | Should-BeLessThanOrEqual 2 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeLike' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeLike' {
                        It 'Should -BeLike' {
                            'ExpectedString' | Should -BeLike 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeLike' {
                        It 'Should -BeLike' {
                            'ExpectedString' | Should-BeLikeString 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLike' {
                        It 'Should -BeLike' {
                            'ExpectedString' | Should-BeLikeString -Because 'BecauseString' -Expected 'Expected*'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLike' {
                        It 'Should -BeLike' {
                            'ExpectedString' | Should-BeLikeString 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeLikeExactly' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeLikeExactly' {
                        It 'Should -BeLikeExactly' {
                            'ExpectedString' | Should -BeLikeExactly 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeLikeExactly' {
                        It 'Should -BeLikeExactly' {
                            'ExpectedString' | Should-BeLikeString -CaseSensitive 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLikeExactly' {
                        It 'Should -BeLikeExactly' {
                            'ExpectedString' | Should-BeLikeString -CaseSensitive -Because 'BecauseString' -Expected 'Expected*'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeLikeExactly' {
                        It 'Should -BeLikeExactly' {
                            'ExpectedString' | Should-BeLikeString -CaseSensitive 'Expected*' -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeIn without a pipeline' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            Should -BeIn @('a', 'b') -Because 'BecauseString' -ActualValue $resultValue
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            Should-ContainCollection @('a', 'b') -Because 'BecauseString' -Expected $resultValue
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            Should-ContainCollection -Actual @('a', 'b') -Because 'BecauseString' -Expected $resultValue
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            Should-ContainCollection $resultValue @('a', 'b') -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -BeIn with a pipeline' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            $resultValue | Get-Something | Should -BeIn @('a', 'b') -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {

                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            @('a', 'b') | Should-ContainCollection ($resultValue | Get-Something) -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            @('a', 'b') | Should-ContainCollection -Because 'BecauseString' -Expected ($resultValue | Get-Something)
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -BeIn' {
                        It 'Should -BeIn' {
                            @('a', 'b') | Should-ContainCollection ($resultValue | Get-Something) -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -Invoke' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Invoke' {
                        It 'Should -Invoke' {
                            'TestCommand' | Should -Invoke 'TestCommand' -Times 3 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Invoke' {
                        It 'Should -Invoke' {
                            'TestCommand' | Should-Invoke 'TestCommand' -Because 'BecauseString' -Times 3
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Invoke' {
                        It 'Should -Invoke' {
                            'TestCommand' | Should-Invoke -Because 'BecauseString' -CommandName 'TestCommand' -Times 3
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Invoke' {
                        It 'Should -Invoke' {
                            'TestCommand' | Should-Invoke 'TestCommand' 3 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Should -HaveCount' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -HaveCount' {
                        It 'Should -HaveCount' {
                            $array | Should -HaveCount 3 -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should convert the syntax correctly' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -HaveCount' {
                        It 'Should -HaveCount' {
                            $array | Should-BeCollection -Because 'BecauseString' -Count 3
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should convert using named parameters correctly' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -HaveCount' {
                        It 'Should -HaveCount' {
                            $array | Should-BeCollection -Because 'BecauseString' -Count 3
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should convert using positional parameters correctly' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -HaveCount' {
                        It 'Should -HaveCount' {
                            $array | Should-BeCollection -Because 'BecauseString' -Count 3
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting several files' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should -Be $true -Because 'BecauseString'
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath1 = Join-Path -Path $TestDrive -ChildPath 'Mock1.Tests.ps1'

                Set-Content -Path $mockScriptFilePath1 -Value $mockAstExtentText -Encoding 'utf8'

                $mockScriptFilePath2 = Join-Path -Path $TestDrive -ChildPath 'Mock2.Tests.ps1'

                Set-Content -Path $mockScriptFilePath2 -Value $mockAstExtentText -Encoding 'utf8'
            }

            Context 'When passing files through parameter' {
                It 'Should not throw an exception' {
                    $null = Convert-PesterSyntax -Path $mockScriptFilePath1, $mockScriptFilePath2 -PassThru
                }
            }

            Context 'When passing files through pipeline' {
                It 'Should not throw an exception' {
                    $null = $mockScriptFilePath1, $mockScriptFilePath2 | Convert-PesterSyntax -PassThru
                }
            }
        }

        Context 'When passing unknown operator for Should command' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Unknown operator' {
                        It 'Should -BeNull' {
                            Should -BeNull
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'

                Mock -CommandName Write-Warning
            }

            It 'Should not throw an exception' {
                $null = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru
                #Get-ShouldCommandOperatorName does not yet support the `Should` operator that was found in file '/private/tmp/Pester_maij/Mock.Tests.ps1', or the operator name is short form instead of the full operator name. Extent: `Should -BeNull`
                Should-Invoke -CommandName Write-Warning -Exactly -ParameterFilter { $Message -like '*Get-ShouldCommandOperatorName does not yet support the*Should*operator*in file*Should -BeNull*' } -Scope It -Times 1
            }
        }

        Context 'When there are no Pester commands' {
            BeforeAll {
                $mockAstExtentText = {
                    $a = 1 + 1
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should not throw an exception' {
                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockAstExtentText -TrimWhitespace
            }
        }

        Context 'When saving the converted script back to the original file' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            Should -Be 1
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should not throw an exception' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            Should-Be 1
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                Convert-PesterSyntax -Path $mockScriptFilePath -Force

                Get-Content -Raw -Path $mockScriptFilePath | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When saving the converted script to a different output path' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            Should -Be 1
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'

                # Mock paths for testing
                $mockNonExistentPath = Join-Path -Path $TestDrive -ChildPath 'NonExistentPath'
                $mockFilePath = Join-Path -Path $TestDrive -ChildPath 'MockFile.txt'
                $mockOutputPath = Join-Path -Path $TestDrive -ChildPath 'MockDirectory'

                # Create a mock file
                New-Item -Path $mockFilePath -ItemType 'File' -Force | Out-Null

                # Create a mock directory
                New-Item -Path $mockOutputPath -ItemType 'Directory' -Force | Out-Null
            }

            It 'Should throw an error when the output path does not exist' {
                {
                    Convert-PesterSyntax -Path $mockScriptFilePath -OutputPath $mockNonExistentPath -Force
                } | Should-Throw -FullyQualifiedErrorId 'CPS0002,Convert-PesterSyntax'
            }

            It 'Should throw an error when the output path is not a directory' {
                {
                    Convert-PesterSyntax -Path $mockScriptFilePath -OutputPath $mockFilePath -Force
                } | Should-Throw -FullyQualifiedErrorId 'CPS0003,Convert-PesterSyntax'
            }

            It 'Should work correctly when the output path is a valid directory' {
                $result = Convert-PesterSyntax -Path $mockScriptFilePath -OutputPath $mockOutputPath -Force

                Should-BeNull -Actual $result -Because 'The function should not return anything when saving the converted script to a different output path'
            }
        }

        Context 'When no version parameter is specified' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should -Be $true
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should default to Pester6 conversion' {
                $mockExpectedConvertedScript = {
                    Describe 'Should -Be' {
                        It 'Should -Be' {
                            $true | Should-Be $true
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }

        Context 'When converting Assert-MockCalled' {
            BeforeAll {
                $mockAstExtentText = {
                    Describe 'Assert-MockCalled' {
                        It 'Assert-MockCalled' {
                            Assert-MockCalled 'Get-Something' -Times 1 -Exactly -Scope It -ParameterFilter { $Path -eq 'value' }
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $mockScriptFilePath = Join-Path -Path $TestDrive -ChildPath 'Mock.Tests.ps1'

                Set-Content -Path $mockScriptFilePath -Value $mockAstExtentText -Encoding 'utf8'
            }

            It 'Should return the correct converted script' {
                $mockExpectedConvertedScript = {
                    Describe 'Assert-MockCalled' {
                        It 'Assert-MockCalled' {
                            Should-Invoke 'Get-Something' -Exactly -ParameterFilter { $Path -eq 'value' } -Scope It -Times 1
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using named parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Assert-MockCalled' {
                        It 'Assert-MockCalled' {
                            Should-Invoke -CommandName 'Get-Something' -Exactly -ParameterFilter { $Path -eq 'value' } -Scope It -Times 1
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UseNamedParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }

            It 'Should return the correct converted script using positional parameters' {
                $mockExpectedConvertedScript = {
                    Describe 'Assert-MockCalled' {
                        It 'Assert-MockCalled' {
                            Should-Invoke 'Get-Something' 1 -Exactly -ParameterFilter { $Path -eq 'value' } -Scope It
                        }
                    }
                }.Ast.GetScriptBlock().ToString()

                $result = Convert-PesterSyntax -Path $mockScriptFilePath -UsePositionalParameters -PassThru

                $result | Should-BeString -CaseSensitive -Expected $mockExpectedConvertedScript -TrimWhitespace
            }
        }
    }
}
