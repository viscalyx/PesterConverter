[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Get-PipelineBeforeShould' {
    It 'Should return the correct script block from a parameter' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Should -Not -Throw 'MockErrorMessage' -ActualValue {
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                }
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive "{
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                }"
        }
    }

    It 'Should return the correct extent text from a parameter when the a variable is used' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                $mockScriptBlock = {
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                }

                Should -Not -Throw 'MockErrorMessage' -ActualValue $mockScriptBlock
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive '$mockScriptBlock'
        }
    }

    It 'Should return the correct extent text from a pipeline' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                {
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                } | Should -Not -Throw 'MockErrorMessage'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive "{
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                }"
        }
    }

    It 'Should return the correct extent text from a pipeline when the a variable is used' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                $mockScriptBlock = {
                    Write-Error -Message 'MockErrorMessage' -ErrorId 'MockErrorId' -Category 'InvalidOperation' -TargetObject 'MockTargetObject' -ErrorAction 'Stop'
                }

                $mockScriptBlock | Should -Not -Throw 'MockErrorMessage'
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive '$mockScriptBlock'
        }
    }

    It 'Should return the correct extent text from a pipeline when there are several pipeline elements' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Get-Something | Get-ScriptBlock | Should -Not -Throw 'MockErrorMessage'
            }.Ast.EndBlock.Statements[0].PipelineElements[-1]

            Set-StrictMode -Version 1.0
            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive 'Get-Something | Get-ScriptBlock'
        }
    }

    It 'Should return the correct extent text from a pipeline when there are several pipeline elements on separate rows' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Get-Something |
                    Get-ScriptBlock |
                        Should -Not -Throw 'MockErrorMessage'
            }.Ast.EndBlock.Statements[0].PipelineElements[-1]

            Set-StrictMode -Version 1.0
            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeString -CaseSensitive 'Get-Something |
                    Get-ScriptBlock'
        }
    }

    Context 'When the assertion is in the middle of a pipeline' {
        It 'Should return only the input up to the preceding command' {
            InModuleScope -ScriptBlock {
                $mockCommandAst = {
                    'Out-Null' | Get-ScriptBlock | Should -Not -Throw | Out-Null
                }.Ast.EndBlock.Statements[0].PipelineElements[2]

                Set-StrictMode -Version 1.0
                $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParsePipeline

                $result | Should-BeString -Expected "'Out-Null' | Get-ScriptBlock"
            }
        }
    }

    It 'Should return $null when there is no pipeline input or parameter input' {
        InModuleScope -ScriptBlock {
            $mockCommandAst = {
                Should -Not -Throw
            }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-PipelineBeforeShould -CommandAst $mockCommandAst -ParameterName 'ActualValue' -ParsePipeline

            $result | Should-BeNull
        }
    }
}
