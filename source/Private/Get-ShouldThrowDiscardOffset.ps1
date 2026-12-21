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

    # Follow grouping parentheses while the assertion is the last command in each pipeline.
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

        if ($pipeline.Parent -is [System.Management.Automation.Language.NamedBlockAst] -or
            $pipeline.Parent -is [System.Management.Automation.Language.StatementBlockAst])
        {
            return $pipeline.Extent.StartOffset
        }

        if ($pipeline.Parent -isnot [System.Management.Automation.Language.ParenExpressionAst])
        {
            break
        }

        $current = $pipeline.Parent.Parent
    }

    return $null
}
