[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

Describe 'Get-ShouldCommandOperatorName' {
    It 'Should return the correct operator name ''<_>''' -ForEach @(
        'Be',
        'BeExactly',
        'BeGreaterThan',
        'BeLessOrEqual',
        'BeIn',
        'BeLessThan',
        'BeGreaterOrEqual',
        'BeLike',
        'BeLikeExactly',
        'BeNullOrEmpty',
        'BeOfType',
        'BeTrue',
        'BeFalse',
        'Contain',
        'Exist',
        'FileContentMatch',
        'FileContentMatchExactly',
        'FileContentMatchMultiline',
        'FileContentMatchMultilineExactly',
        'HaveCount',
        'HaveParameter',
        'Match',
        'MatchExactly',
        'Throw',
        'InvokeVerifiable',
        'Invoke'
    ) {
        InModuleScope -Parameters @{
            OperatorName = $_
        } -ScriptBlock {
            $mockScriptBlock = [ScriptBlock]::Create(('Should -{0} 1' -f $OperatorName))

            $mockCommandAst = $mockScriptBlock.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-ShouldCommandOperatorName -CommandAst $mockCommandAst

            $result | Should-BeString -CaseSensitive -Expected $OperatorName
        }
    }

    It 'Should return the correct operator name for alias ''<AliasOperatorName>''' -ForEach @(
        @{
            AliasOperatorName = 'EQ'
            OperatorName = 'Be'
        },
        @{
            AliasOperatorName = 'CEQ'
            OperatorName = 'BeExactly'
        },
        @{
            AliasOperatorName = 'GT'
            OperatorName = 'BeGreaterThan'
        },
        @{
            AliasOperatorName = 'LE'
            OperatorName = 'BeLessOrEqual'
        },
        @{
            AliasOperatorName = 'LT'
            OperatorName = 'BeLessThan'
        },
        @{
            AliasOperatorName = 'GE'
            OperatorName = 'BeGreaterOrEqual'
        },
        @{
            AliasOperatorName = 'HaveType'
            OperatorName = 'BeOfType'
        },
        @{
            AliasOperatorName = 'CMATCH'
            OperatorName = 'MatchExactly'
        }
    ) {
        InModuleScope -Parameters $_ -ScriptBlock {
            $mockScriptBlock = [ScriptBlock]::Create(('Should -{0} 1' -f $AliasOperatorName))

            $mockCommandAst = $mockScriptBlock.Ast.Find({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $false)

            $result = Get-ShouldCommandOperatorName -CommandAst $mockCommandAst

            $result | Should-BeString -CaseSensitive -Expected $OperatorName
        }
    }
}
