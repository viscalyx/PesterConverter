# Changelog for PesterConverter

The format is based on and uses the types of changes according to [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Keep the commands after `Should -Not -Throw` in a pipeline. Run the script
  block once and discard its output in _Pester_ 6
  ([issue #65](https://github.com/viscalyx/PesterConverter/issues/65)).
- Preserve the type of a single piped item or an array protected by a unary
  comma in `Should-HaveType` and `Should-NotHaveType` in _Pester_ 6
  ([issue #51](https://github.com/viscalyx/PesterConverter/issues/51)).

## [0.3.0] - 2026-12-21

### Added

- Added shared _Codex_ settings and coding instructions for contributors,
  including dependency setup, _PowerShell_ error handling, and source
  version rules for _Pester_ conversion fixtures.

### Changed

- Bump action Stale to v11
- Moved module setup and cleanup for all unit tests to
  `tests/Unit/Pester.BeforeContainer.ps1`.

### Fixed

- `Convert-PesterSyntax` now discards the error record from standalone
  foreground `Should -Throw` assertions without **-PassThru** in _Pester_ 6.
  This includes assertions inside standalone `$()` and `@()` expressions.
  The converter preserves captured output and command arguments.
  Background pipelines still return the job object
  ([issue #59](https://github.com/viscalyx/PesterConverter/issues/59)).
  Converted `Should -Throw`, `Should -BeTrue`, `Should -BeFalse`, and
  `Should -BeNullOrEmpty` assertions now use **-Because** by name, as
  _Pester_ 6 requires.
- Fixed integration checks that failed to install _Pester_ 5. All three
  platforms now use _Pester_ 5.9.0 and _Pester_ 6 from the build artifact.

## [0.2.2] - 2026-07-06

### Changed

- Update documentation

## [0.2.1] - 2026-06-30

### Changed

- Improve bootstrap of tests

### Fixed

- Warns for an unsupported conversion scenario where a Pester command calls
  another Pester command, for example in a `FilterScript` scriptblock. If
  such edge case is found it is skipped. Another conversion pass on the
  converted file will convert those recursively used Pester commands.
  Fixes [issue #36](https://github.com/viscalyx/PesterConverter/issues/46).
- Enable integration tests that was disabled.

## [0.2.0] - 2026-06-29

### Added

- Public commands:
  - `Convert-PesterSyntax`
    - Add support for `Should` operators:
      - Be
      - BeExactly
      - BeFalse
      - BeGreaterOrEqual
      - BeGreaterThan
      - BeIn
      - BeLessOrEqual
      - BeLessThan
      - BeLike
      - BeLikeExactly
      - BeNullOrEmpty
      - BeOfType
      - BeTrue
      - Contain
      - HaveCount
      - Invoke
      - Match
      - MatchExactly
      - Throw
    - Add support for `Assert-MockCalled`.
    - Added new parameter `OutputPath` to write the resulting file to
      a separate path.
- Add integration tests.

### Fixed

- Improve code to resolve ScriptAnalyzer warnings and errors.
- Localize all the strings.
- `Convert-PesterSyntax`
  - The `Should` operators `BeLike` and `BeLikeExactly` was mistakenly not
    calling their respectively conversion function.
  - Correctly handle abbreviated named parameters.
- `Should -BeFalse`, `Should -BeTrue` and `Should -BeNullOrEmpty` are now
  correctly converted when `Because` is the only positional parameter.
- Negated `Should -Not -BeLessThan` now converts to `Should-BeGreaterThanOrEqual`
  to correctly handle scenario when actual value and expected value are the same.
- Negated `Should -Not -BeGreaterThan` now converts to `Should-BeLessThanOrEqual`
  to correctly handle scenario when actual value and expected value are the same.
- Fix parameter name in `Convert-ShouldBeOfType`
- Minor change to `Get-AstDefinition` to handle when a file is not correctly
  parsed.
- Some code cleanup.
- Fix incorrect position value in Get-PesterCommandParameter.
- Update PowerShell version requirement to 7.1.
- `Get-PesterCommandParameter`
  - Now supports Switch parameters.
  - Also supports when Switch parameters is the last parameter on the extent.
- Update test assertions to use Pester v6 syntax.
- Updated conversion documentation for `Should -Invoke`, `Should -Not -Invoke`
  and `Should -HaveCount`.
- Now converting `Should -HaveCount` works when `-Not:$false` is specified.
- Bump action Stale to v10
- Bump action Checkout to v7
- Bump action codeql-action/upload-sarif to v4
- Improve the warning message when user have user short form of a parameter name.
