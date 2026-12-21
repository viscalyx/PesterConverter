---
description: Viscalyx-specific guidelines for AI development.
applyTo: "**"
---

# Requirements

## Build & Test Workflow Requirements
- Never use VS Code task, always use PowerShell scripts via terminal, from repository root
- Setup build and test environment (once per `pwsh` session): `./build.ps1 -Tasks noop`
- Build project before running tests: `./build.ps1 -Tasks build`
- Run tests without coverage (wildcards allowed): `Invoke-PesterJob -Path '{tests filepath}' -SkipCodeCoverage`
- Run tests with coverage (wildcards allowed): `Invoke-PesterJob -Path '{tests filepath}' -EnableSourceLineMapping -FilterCodeCoverageResult '{pattern}'`
- Run QA tests: `Invoke-PesterJob -Path 'tests/QA' -SkipCodeCoverage`
- Never run integration tests locally

## Naming
- Public commands: `{Verb}-{Noun}` format
- Private function: `{Verb}-{Noun}` format

## Documentation
Write all documentation in [ASD-STE100 Simplified Technical English][ste].
Keep identifiers, literal values, and quoted messages exactly as they appear
in the product.

Update `.build/README.md` only when you add, remove, or rename a script in
`.build/` or change its documented behavior. Keep each section specific to
one script in that directory.

[ste]: https://www.asd-ste100.org/
