---
description: Guidelines for writing and maintaining unit tests using Pester.
applyTo: "tests/[Uu]nit/**/*.[Tt]ests.ps1"
---

# Unit Tests Guidelines

- For localized strings, get the expected text with
  `InModuleScope -ScriptBlock { $script:localizedData.Key }`. Format it with
  the test inputs as needed. This applies to wildcard matches in
  `Should-Throw` too. If a mock supplies the error text, compare against
  the mock's value.
- Mock files: Use `$TestDrive` variable (path to the test drive)
- All public commands require parameter set validation tests

## Test Setup Requirements

Start each new unit test file with this header before the first `Describe`
block. Include `BeforeAll` only if the file needs additional setup and
`AfterAll` only if it needs additional cleanup. Omit empty blocks.

```powershell
[System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '')]
param ()

BeforeAll {}

AfterAll {}
```

`tests/Unit/Pester.BeforeContainer.ps1` defines the _Pester_ defaults,
setup, and cleanup shared by all unit tests. Add code to this script only
if it applies to every unit test file. If the module requires stub types
at import time, load them before the shared module import.

If setup changes an existing environment variable, restore its previous
value in `AfterAll`.

## Required Test Templates

### Parameter Set Validation
Adapt it to the command and module under test.

Single parameter set:
```powershell
It 'Should have the correct parameters in parameter set <ExpectedParameterSetName>' -ForEach @(
    @{
        ExpectedParameterSetName = '{ParameterSetName}' # e.g. __AllParameterSets
        ExpectedParameters = '[-Parameter1] <Type> [-Parameter2] <Type> [<CommonParameters>]'
    }
) {
    $result = (Get-Command -Name 'CommandName').ParameterSets |
        Where-Object -FilterScript { $_.Name -eq $ExpectedParameterSetName } |
        Select-Object -Property @(
            @{ Name = 'ParameterSetName'; Expression = { $_.Name } },
            @{ Name = 'ParameterListAsString'; Expression = { $_.ToString() } }
        )
    $result.ParameterSetName | Should-Be $ExpectedParameterSetName
    $result.ParameterListAsString | Should-Be $ExpectedParameters
}
```

Multiple parameter sets: Use same pattern with multiple hashtables in `-ForEach` array.

### Parameter Properties
```powershell
It 'Should have ParameterName as a mandatory parameter' {
    $parameterInfo = (Get-Command -Name 'CommandName').Parameters['ParameterName']
    $parameterInfo.Attributes.Mandatory | Should-BeTrue
}
```
