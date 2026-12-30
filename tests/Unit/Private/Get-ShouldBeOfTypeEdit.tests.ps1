[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Get-ShouldBeOfTypeEdit' {
    Context 'When the pipeline input contains an assertion' {
        It 'Should consume only edits within the input' {
            InModuleScope -ScriptBlock {
                $scriptText = '    { 1 | Should -Be 1 } | Should -BeOfType [scriptblock] | Out-Null'
                $scriptAst = [System.Management.Automation.Language.Parser]::ParseInput($scriptText, [ref] $null, [ref] $null)
                $commandAst = $scriptAst.EndBlock.Statements[0].PipelineElements[1]
                $edits = [System.Collections.Generic.List[System.Collections.Hashtable]]::new()
                $edits.Add(@{
                    StartOffset = $scriptText.IndexOf('Should -Be 1')
                    Length      = 'Should -Be 1'.Length
                    Text        = 'Should-Be 1'
                })
                $edits.Add(@{
                    StartOffset = $scriptText.IndexOf('Out-Null')
                    Length      = 8
                    Text        = 'Write-Output'
                })

                Set-StrictMode -Version 1.0
                $result = Get-ShouldBeOfTypeEdit -CommandAst $commandAst -ConvertParameters @{ Pester6 = $true } -Edits $edits

                $result.StartOffset | Should-Be -Expected 4
                $result.Length | Should-Be -Expected ($scriptText.IndexOf(' | Out-Null') - 4)
                $result.Text | Should-BeString -CaseSensitive 'Should-HaveType ([scriptblock]) -Actual ({ 1 | Should-Be 1 })'
                $edits.Count | Should-Be -Expected 1
                $edits[0].Text | Should-BeString -CaseSensitive 'Write-Output'
            }
        }
    }
}
