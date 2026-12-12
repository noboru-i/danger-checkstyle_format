# danger-checkstyle_format

[![CI](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml)

Checkstyle 形式の XML レポートを Danger の警告に変換するプラグインです。

## インストール

```sh
gem install danger-checkstyle_format
```

## 使い方

Dangerfile で XML 内のパスの基準を設定し、ファイルから報告します。

```ruby
checkstyle_format.base_path = Dir.pwd
checkstyle_format.report 'app/build/reports/checkstyle/checkstyle.xml'
```

XML 文字列を渡す場合は `checkstyle_format.report_by_text(xml)` を使います。既定ではインラインで報告します。従来の第2位置引数と、`inline_mode:` キーワードの両方が使えます。`false` を指定した非インライン報告は未実装です。

## 開発・CI

`.ruby-version` に記載の Ruby を使い、`Gemfile.lock` に記載の Bundler で依存関係をインストールします。

```sh
bundle install
bundle exec rake spec
```

`rake spec` は RSpec、RuboCop、`danger plugins lint` を実行します。テストには Git リモートが設定された clone を使ってください。ファイル変更を監視する場合は `bundle exec guard` を使えます。

GitHub Actions の `CI` ワークフローは `main` への push、`main` 向け Pull Request、手動実行を対象とし、同じ `rake spec` を実行する構成です。
