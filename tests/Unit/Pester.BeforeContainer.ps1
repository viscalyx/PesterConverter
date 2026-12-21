<#
    .SYNOPSIS
        Configure Pester for each unit test file.

    .DESCRIPTION
        Import PesterConverter and set the module defaults before each file runs.
        Remove the defaults and unload the module after the file finishes.

    .INPUTS
        None.

    .OUTPUTS
        None.

    .EXAMPLE
        Invoke-Pester -Path 'tests/Unit'
#>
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

    Get-Module -Name $script:moduleName -All | Remove-Module -Force
}
