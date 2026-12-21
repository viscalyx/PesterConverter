[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Get-CommandName' {
    Context 'When the command element is a StringConstantExpressionAst' {
        It 'returns the command name from the value property' {
            InModuleScope -ScriptBlock {
                $mockCommandAst = {
                    Get-Process -Name 'powershell'
                }.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

                $result = Get-CommandName -CommandAst $mockCommandAst
                $result | Should -Be 'Get-Process'
            }
        }
    }
}
