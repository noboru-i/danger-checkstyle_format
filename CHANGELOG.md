# Changelog

## [Unreleased]

### Compatibility

- The plugin now requires Ruby 3.2 or later and Ox 2.14.19 or later within the 2.x series. If your bundle locks an older Ox, update it along with the plugin. This avoids native extension loading problems on Ruby 3.2 and ensures Ox declares its BigDecimal dependency on newer Ruby versions ([#11](https://github.com/noboru-i/danger-checkstyle_format/issues/11)).
- `report` and `report_by_text` now accept `inline_mode:` as well as the existing second positional argument. Inline reporting remains the default; `false` is still unsupported.

### Fixed

- Reports without an XML declaration now produce warnings instead of silently skipping violations ([#10](https://github.com/noboru-i/danger-checkstyle_format/issues/10)).
- `base_path` now matches a literal directory prefix, so paths containing parentheses or dots map to the correct files. If you escaped parentheses as a workaround, remove those escapes ([#8](https://github.com/noboru-i/danger-checkstyle_format/issues/8)).

### Documentation and maintenance

- Added English and Japanese usage examples showing how Checkstyle XML becomes an inline warning ([#3](https://github.com/noboru-i/danger-checkstyle_format/issues/3)).
- Replaced Travis CI with GitHub Actions, added tests and package checks on Ruby 3.2, 3.3, 3.4 and 4.0, and configured RubyGems Trusted Publishing for release tags.

## [0.1.1] - 2017-12-25

- Updated development dependencies, including RuboCop and YARD. The reporting code was unchanged.

## [0.1.0] - 2017-09-07

- Added `checkstyle_format.report_by_text(xml)` to report warnings directly from an XML string without writing a report file.

## [0.0.4] - 2017-09-05

- Moved `CheckstyleError` out of the plugin class into its own file to address a Danger lint warning.

## [0.0.3] - 2017-08-31

- Included the `base_path` fix from the 0.0.2 tag. Only the version and lockfile changed between the two tags.

## [0.0.2] - 2017-08-31 (Git tag)

This date is the tag date. The [RubyGems version history](https://rubygems.org/gems/danger-checkstyle_format/versions) does not list 0.0.2.

- Accepted `base_path` with or without a trailing slash and updated the Dangerfile example.
- Stopped printing the violation count to standard output.

## [0.0.1] - 2017-08-31

- Initial release. Read Checkstyle XML files with `checkstyle_format.report` and report violations as Danger warnings with a file path and line number.

[Unreleased]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.1.1...main
[0.1.1]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.0.4...v0.1.0
[0.0.4]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.0.3...v0.0.4
[0.0.3]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.0.2...v0.0.3
[0.0.2]: https://github.com/noboru-i/danger-checkstyle_format/compare/v0.0.1...v0.0.2
[0.0.1]: https://github.com/noboru-i/danger-checkstyle_format/tree/v0.0.1
