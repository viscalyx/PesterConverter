[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Test-IsPipelinePart' {
    It 'Should return $false for a command that is not part of a pipeline' {
        InModuleScope -ScriptBlock {
            $mockCommandAstPester5 = {
                Should -BeIn @('ExpectedValue1', 'ExpectedValue2') 'BecauseString'
            }.Ast.FindAll({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Test-IsPipelinePart -CommandAst $mockCommandAstPester5[0]

            $result | Should-BeFalse
        }
    }

    It 'Should return $true for a command that is part of a pipeline' {
        InModuleScope -ScriptBlock {
            # Using FindAll() to get the correct AST element we need to pass.
            $mockCommandAstPester5 = {
                'ActualValue' | Get-Something | Should -BeIn @('ExpectedValue1', 'ExpectedValue2') 'BecauseString'
            }.Ast.FindAll({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Test-IsPipelinePart -CommandAst $mockCommandAstPester5[1]

            $result | Should-BeTrue
        }
    }
}
