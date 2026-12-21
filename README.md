# danger-checkstyle_format

[![CI](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml)

[日本語](README.ja.md)

A Danger plugin that reports warnings from Checkstyle XML files.

## Installation

Starting with version 0.2.0, the plugin requires Ruby 3.2 or later and Ox `>= 2.14.19, < 3.0`. See the [upgrade notes](CHANGELOG.md) if you use an earlier version.

```sh
gem install danger-checkstyle_format
```

## Usage

### Example: an inline warning on GitHub

If line 12 of `app/src/main/java/Greeter.java` is in the pull request diff, Danger can post an inline comment like this:

> `app/src/main/java/Greeter.java` · line 12
>
> ⚠️ Missing a Javadoc comment.

The plugin reports each `<error>` as a Danger warning, even when Checkstyle sets `severity="error"`. The warning text comes from `message`.

**Checkstyle report** (`app/build/reports/checkstyle/checkstyle.xml`):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<checkstyle version="10.12.0">
  <file name="/work/demo/app/src/main/java/Greeter.java">
    <error line="12" severity="error" message="Missing a Javadoc comment."
           source="com.puppycrawl.tools.checkstyle.checks.javadoc.MissingJavadocMethodCheck"/>
  </file>
</checkstyle>
```

**Dangerfile** (run Danger from the repository root, `/work/demo`):

```ruby
checkstyle_format.base_path = Dir.pwd
checkstyle_format.report 'app/build/reports/checkstyle/checkstyle.xml'
```

The plugin strips `/work/demo/` from the XML file name to get the repository-relative path shown above. If Checkstyle ran in a different workspace, set `base_path` to the repository root **as it appears in the XML**, not the directory containing the report.

To report from an XML string instead, use `checkstyle_format.report_by_text(xml)`. Both methods report inline by default. They accept either the legacy second positional argument or the `inline_mode:` keyword. Passing `false` raises an error because non-inline reporting is not implemented.

## Development and CI

Use the Ruby version in `.ruby-version` and the Bundler version in `Gemfile.lock`:

```sh
bundle install
bundle exec rake spec
```

The `rake spec` task runs RSpec, RuboCop, and `danger plugins lint`. Run it from a clone with a Git remote configured. To rerun tests as files change, use `bundle exec guard`.

The GitHub Actions `CI` workflow runs the same task on pushes to `main`, pull requests targeting `main`, and manual runs.
