<#
    .SYNOPSIS
        Finds where to insert a null assignment for a positive Should -Throw assertion.

    .DESCRIPTION
        Pester 6 returns an error record by default. Discard the record only for
        standalone foreground assertions that do not request it with -PassThru.

    .PARAMETER CommandAst
        Specifies the original Should -Throw command.

    .EXAMPLE
        $commandAst = { { throw 'sample' } | Should -Throw }.Ast.EndBlock.Statements[0].PipelineElements[-1]
        Get-ShouldThrowDiscardOffset -CommandAst $commandAst

        Returns the start offset of the pipeline that supplies the script block.

    .INPUTS
        None.

    .OUTPUTS
        `System.Int32` The start offset, or no output if the pipeline must stay intact.
#>
function Get-ShouldThrowDiscardOffset
{
    [CmdletBinding()]
    [OutputType([System.Int32])]
    param
    (
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.Language.CommandAst]
        $CommandAst
    )

    foreach ($element in $CommandAst.CommandElements)
    {
        if ($element -is [System.Management.Automation.Language.CommandParameterAst])
        {
            $parameterName = ConvertTo-ActualParameterName -CommandName 'Should' -NamedParameter $element.ParameterName

            # Recognize literal false, including ($false), without evaluating the test script.
            if ($parameterName -eq 'PassThru' -and $element.Argument.Extent.Text -notmatch '^[\s(]*\$false[\s)]*$')
            {
                return $null
            }
        }
    }

    # Follow the output until a consumer or the current script block ends the search.
    $discardOffset = $null
    $current = $CommandAst
    while ($current.Parent -is [System.Management.Automation.Language.PipelineAst] -and
        $current.Parent.PipelineElements[-1] -eq $current)
    {
        $pipeline = $current.Parent

        # A background pipeline returns a job that the caller can use.
        if ($pipeline.Background)
        {
            return $null
        }

        $parent = $pipeline.Parent

        # Keep the assignment inside the block so other statements can still return output.
        while ($parent -is [System.Management.Automation.Language.StatementBlockAst])
        {
            $discardOffset ??= $pipeline.Extent.StartOffset
            $parent = $parent.Parent

            if ($parent -is [System.Management.Automation.Language.CatchClauseAst])
            {
                $parent = $parent.Parent
            }

            # Control-flow statements pass their body output to the enclosing scope.
            if ($parent -is [System.Management.Automation.Language.StatementAst])
            {
                $parent = $parent.Parent
            }
        }

        if ($parent -is [System.Management.Automation.Language.NamedBlockAst])
        {
            return $discardOffset ?? $pipeline.Extent.StartOffset
        }

        # Only follow (), $(), and @() when they form a pipeline element.
        if ($parent.Parent -isnot [System.Management.Automation.Language.CommandExpressionAst] -or
            ($parent -isnot [System.Management.Automation.Language.ParenExpressionAst] -and
                $parent -isnot [System.Management.Automation.Language.SubExpressionAst] -and
                $parent -isnot [System.Management.Automation.Language.ArrayExpressionAst]))
        {
            break
        }

        $current = $parent.Parent
    }

    return $null
}
