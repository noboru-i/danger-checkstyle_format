# danger-checkstyle_format

[![CI](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml)

[English](README.md)

Checkstyle 形式の XML レポートを Danger の警告に変換するプラグインです。

## インストール

`main` ブランチのプラグインには Ruby 3.2 以降が必要です。

```sh
gem install danger-checkstyle_format
```

## 使い方

Dangerfile で XML 内のファイル名の基準ディレクトリを設定し、レポートのパスを渡します。

```ruby
checkstyle_format.base_path = Dir.pwd
checkstyle_format.report 'app/build/reports/checkstyle/checkstyle.xml'
```

XML 文字列を渡す場合は `checkstyle_format.report_by_text(xml)` を使います。どちらのメソッドも既定ではインラインで報告します。従来の第2位置引数と `inline_mode:` キーワードの両方が使えます。非インライン報告は未実装のため、`false` を指定するとエラーになります。

## 開発・CI

`.ruby-version` に記載の Ruby と、`Gemfile.lock` に記載の Bundler を使います。

```sh
bundle install
bundle exec rake spec
```

`rake spec` は RSpec、RuboCop、`danger plugins lint` を実行します。テストには Git リモートが設定された clone を使ってください。ファイル変更時にテストを再実行するには、`bundle exec guard` を使います。

GitHub Actions の `CI` ワークフローは `main` への push、`main` 向け Pull Request、手動実行で同じタスクを実行します。
