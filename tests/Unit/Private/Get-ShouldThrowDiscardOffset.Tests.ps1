[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

BeforeAll {
    $script:moduleName = 'PesterConverter'
    Import-Module -Name $script:moduleName -ErrorAction 'Stop'

    $PSDefaultParameterValues['InModuleScope:ModuleName'] = $script:moduleName
    $PSDefaultParameterValues['Mock:ModuleName'] = $script:moduleName
    $PSDefaultParameterValues['Should-Invoke:ModuleName'] = $script:moduleName
    $PSDefaultParameterValues['Should-NotInvoke:ModuleName'] = $script:moduleName
}

AfterAll {
    $PSDefaultParameterValues.Remove('InModuleScope:ModuleName')
    $PSDefaultParameterValues.Remove('Mock:ModuleName')
    $PSDefaultParameterValues.Remove('Should-Invoke:ModuleName')
    $PSDefaultParameterValues.Remove('Should-NotInvoke:ModuleName')
}

Describe 'Get-ShouldThrowDiscardOffset' {
    Context 'When a standalone pipeline starts after indentation' {
        It 'Should return the offset of the first pipeline element' {
            InModuleScope -ScriptBlock {
                $scriptText = '    $action | Should -Throw'
                $scriptAst = [System.Management.Automation.Language.Parser]::ParseInput($scriptText, [ref] $null, [ref] $null)
                $commandAst = $scriptAst.EndBlock.Statements[0].PipelineElements[-1]

                Set-StrictMode -Version 1.0
                $result = Get-ShouldThrowDiscardOffset -CommandAst $commandAst

                $result | Should-Be -Expected 4
            }
        }
    }

    BeforeDiscovery {
        $preservedCases = @(
            @{
                Scenario  = 'the assertion runs in the background'
                Assertion = { $action | Should -Throw & }
            }
            @{
                Scenario  = 'the outer pipeline runs in the background'
                Assertion = { ($action | Should -Throw) & }
            }
            @{
                Scenario  = 'the inner pipeline runs in the background'
                Assertion = { ($action | Should -Throw &) }
            }
            @{
                Scenario  = 'the grouped assertion is assigned'
                Assertion = { $record = ($action | Should -Throw) }
            }
            @{
                Scenario  = 'the grouped assertion supplies another command'
                Assertion = { ($action | Should -Throw) | Out-Null }
            }
            @{
                Scenario  = 'the grouped assertion is a command argument'
                Assertion = { Write-Output 'literal' ($action | Should -Throw) }
            }
            @{
                Scenario  = 'a subexpression captures the assertion output'
                Assertion = { $captured = $($action | Should -Throw) }
            }
            @{
                Scenario  = 'an array expression captures the assertion output'
                Assertion = { $captured = @($action | Should -Throw) }
            }
            @{
                Scenario  = 'the pass-through switch is abbreviated'
                Assertion = { $action | Should -Throw -Pass }
            }
        )
    }

    Context 'When <Scenario>' -ForEach $preservedCases {
        It 'Should return no offset' {
            $commandAst = $Assertion.Ast.Find({
                $args[0] -is [System.Management.Automation.Language.CommandAst] -and
                    $args[0].GetCommandName() -eq 'Should'
            }, $true)

            $parameters = @{
                CommandAst = $commandAst
            }

            InModuleScope -Parameters $parameters -ScriptBlock {
                Set-StrictMode -Version 1.0
                $result = Get-ShouldThrowDiscardOffset -CommandAst $CommandAst

                Should-BeNull -Actual $result
            }
        }
    }
}
