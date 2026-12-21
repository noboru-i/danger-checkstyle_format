# danger-checkstyle_format

[![CI](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml)

[日本語](README.ja.md)

A Danger plugin that reports warnings from Checkstyle XML files.

## Installation

The plugin on `main` requires Ruby 3.2 or later.

```sh
gem install danger-checkstyle_format
```

## Usage

In your Dangerfile, set the base path for file names in the XML and pass the path to your report:

```ruby
checkstyle_format.base_path = Dir.pwd
checkstyle_format.report 'app/build/reports/checkstyle/checkstyle.xml'
```

To report from an XML string instead, use `checkstyle_format.report_by_text(xml)`. Both methods report inline by default. They accept either the legacy second positional argument or the `inline_mode:` keyword. Passing `false` raises an error because non-inline reporting is not implemented.

## Development and CI

Use the Ruby version in `.ruby-version` and the Bundler version in `Gemfile.lock`:

```sh
bundle install
bundle exec rake spec
```

The `rake spec` task runs RSpec, RuboCop, and `danger plugins lint`. Run it from a clone with a Git remote configured. To rerun tests as files change, use `bundle exec guard`.

The GitHub Actions `CI` workflow runs the same task on pushes to `main`, pull requests targeting `main`, and manual runs.
