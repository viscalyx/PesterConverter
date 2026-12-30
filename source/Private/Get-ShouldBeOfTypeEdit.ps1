<#
    .SYNOPSIS
        Creates a replacement for a Should -BeOfType assertion.

    .DESCRIPTION
        Moves upstream pipeline elements into the actual argument while keeping
        edits inside the input, comments and redirections.

    .PARAMETER CommandAst
        The Should command to convert.

    .PARAMETER ConvertParameters
        Options for Convert-ShouldBeOfType.

    .PARAMETER Edits
        Pending script edits. Edits contained in the input are consumed here.

    .EXAMPLE
        $commandAst = { $result | Should -BeOfType [string] }.Ast.EndBlock.Statements[0].PipelineElements[1]
        Get-ShouldBeOfTypeEdit -CommandAst $commandAst -ConvertParameters @{ Pester6 = $true } -Edits @()

        Returns one edit spanning the input and the assertion.

    .INPUTS
        None.

    .OUTPUTS
        `System.Collections.Hashtable` The start offset, the number of characters
        to replace, and the replacement text.
#>
function Get-ShouldBeOfTypeEdit
{
    [CmdletBinding()]
    [OutputType([System.Collections.Hashtable])]
    param
    (
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.Language.CommandAst]
        $CommandAst,

        [Parameter(Mandatory = $true)]
        [System.Collections.Hashtable]
        $ConvertParameters,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [System.Collections.Generic.List[System.Collections.Hashtable]]
        $Edits
    )

    $parameters = @{} + $ConvertParameters
    $startOffset = $CommandAst.Extent.StartOffset
    $prefix = ''
    $pipeline = $CommandAst.Parent

    if ((Test-IsPipelinePart -CommandAst $CommandAst) -and $pipeline.PipelineElements.IndexOf($CommandAst) -gt 0)
    {
        $commandIndex = $pipeline.PipelineElements.IndexOf($CommandAst)
        $firstInput = $pipeline.PipelineElements[0]
        $lastInput = $pipeline.PipelineElements[$commandIndex - 1]
        $startOffset = $firstInput.Extent.StartOffset
        $inputStart = $startOffset
        $inputEnd = $lastInput.Extent.EndOffset
        $inputFormat = '({0})'

        if ($commandIndex -eq 1 -and $lastInput -is [System.Management.Automation.Language.CommandExpressionAst] -and
            $lastInput.Redirections.Count -eq 0)
        {
            $expression = $lastInput.Expression

            # A unary comma protects the value from pipeline enumeration in Pester 5.
            if ($expression -is [System.Management.Automation.Language.ParenExpressionAst] -and
                $expression.Pipeline -is [System.Management.Automation.Language.PipelineAst] -and
                $expression.Pipeline.PipelineElements.Count -eq 1 -and
                $expression.Pipeline.PipelineElements[0] -is [System.Management.Automation.Language.CommandExpressionAst] -and
                $expression.Pipeline.PipelineElements[0].Redirections.Count -eq 0)
            {
                $expression = $expression.Pipeline.PipelineElements[0].Expression
            }

            if ($expression -is [System.Management.Automation.Language.ArrayLiteralAst] -and $expression.Elements.Count -eq 1)
            {
                $expression = $expression.Elements[0]
                $inputStart = $expression.Extent.StartOffset
                $inputEnd = $expression.Extent.EndOffset

                if ($expression -is [System.Management.Automation.Language.VariableExpressionAst])
                {
                    $inputFormat = '{0}'
                }
            }
            elseif ($expression -isnot [System.Management.Automation.Language.ConstantExpressionAst] -and
                $expression -isnot [System.Management.Automation.Language.ScriptBlockExpressionAst])
            {
                # Let PowerShell enumerate the expression so a single item retains its own type.
                $inputFormat = '$({0})'
            }
        }

        $source = $pipeline.Extent.Text
        $inputText = $source.Substring($inputStart - $pipeline.Extent.StartOffset, $inputEnd - $inputStart)

        # Fold inner replacements into the input before replacing the whole pipeline.
        $nestedEdits = $Edits.Where({
            $_.StartOffset -ge $inputStart -and ($_.StartOffset + $_.Length) -le $inputEnd
        }) | Sort-Object -Property StartOffset, Length -Descending

        foreach ($edit in $nestedEdits)
        {
            $offset = $edit.StartOffset - $inputStart
            $inputText = $inputText.Remove($offset, $edit.Length).Insert($offset, $edit.Text)
            $null = $Edits.Remove($edit)
        }

        $parameters.PipelineInput = $inputFormat -f $inputText

        $gapStart = $lastInput.Extent.EndOffset
        $gap = $source.Substring($gapStart - $pipeline.Extent.StartOffset, $CommandAst.Extent.StartOffset - $gapStart)

        if ($gap.Contains('#'))
        {
            $tokens = $null
            $null = [System.Management.Automation.Language.Parser]::ParseInput($gap, [ref] $tokens, [ref] $null)
            $indent = [regex]::Match($firstInput.Extent.StartScriptPosition.Line, '^\s*').Value
            $newline = $gap -match '\r?\n' ? $Matches[0] : [System.Environment]::NewLine

            foreach ($token in $tokens)
            {
                if ($token.Kind -eq 'Comment')
                {
                    $prefix += $token.Text + $newline + $indent
                }
            }

            # A newline after return would end the statement before the assertion runs.
            if ($prefix -and $pipeline.Parent -is [System.Management.Automation.Language.ReturnStatementAst])
            {
                $returnExtent = $pipeline.Parent.Extent
                $prefix += $returnExtent.Text.Substring(0, $startOffset - $returnExtent.StartOffset)
                $startOffset = $returnExtent.StartOffset
            }
        }
    }

    $converted = Convert-ShouldBeOfType -CommandAst $CommandAst @parameters

    foreach ($redirect in $CommandAst.Redirections)
    {
        $converted += ' ' + $redirect.Extent.Text
    }

    return @{
        StartOffset = $startOffset
        Length      = $CommandAst.Extent.EndOffset - $startOffset
        Text        = $prefix + $converted
    }
}
