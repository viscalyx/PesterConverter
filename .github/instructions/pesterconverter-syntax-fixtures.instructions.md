---
description: Preserve the source Pester version in conversion fixtures.
applyTo: "tests/Integration/Syntax/v[0-9]*/**/*.[Tt]ests.ps1"
---

# _PesterConverter_ syntax fixtures

Use the _Pester_ version in the fixture's directory name. This rule overrides
the shared _Pester_ 6 syntax requirement only for conversion inputs.

Keep the syntax that `Convert-PesterSyntax` must convert. For example, use
`1 | Should -Be 1` in a `v5` fixture. The converted _Pester_ 6 script should
contain `1 | Should-Be 1`.
