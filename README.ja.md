# danger-checkstyle_format

[![CI](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/noboru-i/danger-checkstyle_format/actions/workflows/ci.yml)

[English](README.md)

Checkstyle 形式の XML レポートを Danger の警告に変換するプラグインです。

## インストール

バージョン 0.2.0 以降では、Ruby 3.2 以降と Ox 2.14.19 以上 3.0 未満が必要です。旧版からの移行時は [変更履歴](CHANGELOG.md) を参照してください。

```sh
gem install danger-checkstyle_format
```

## 使い方

### 表示例：GitHub のインライン警告

`app/src/main/java/Greeter.java` の 12 行目がプルリクエストの差分に含まれている場合、Danger はその行に次のようなコメントを投稿できます。

> `app/src/main/java/Greeter.java` · 12 行目
>
> ⚠️ Missing a Javadoc comment.

このプラグインは、Checkstyle の `severity="error"` も含め、各 `<error>` を Danger の警告として報告します。警告文には `message` の内容を使います。

**Checkstyle レポート**（`app/build/reports/checkstyle/checkstyle.xml`）：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<checkstyle version="10.12.0">
  <file name="/work/demo/app/src/main/java/Greeter.java">
    <error line="12" severity="error" message="Missing a Javadoc comment."
           source="com.puppycrawl.tools.checkstyle.checks.javadoc.MissingJavadocMethodCheck"/>
  </file>
</checkstyle>
```

**Dangerfile**（リポジトリのルート `/work/demo` で Danger を実行する場合）：

```ruby
checkstyle_format.base_path = Dir.pwd
checkstyle_format.report 'app/build/reports/checkstyle/checkstyle.xml'
```

プラグインは XML 内のファイル名から `/work/demo/` を取り除き、上の例のようにリポジトリからの相対パスを取得します。別の環境で Checkstyle を実行した場合、`base_path` にはレポートの保存先ではなく、**XML に記録されたリポジトリのルート**を指定してください。

XML 文字列を渡す場合は `checkstyle_format.report_by_text(xml)` を使います。どちらのメソッドも既定ではインラインで報告します。従来の第2位置引数と `inline_mode:` キーワードの両方が使えます。非インライン報告は未実装のため、`false` を指定するとエラーになります。

## 開発・CI

`.ruby-version` に記載の Ruby と、`Gemfile.lock` に記載の Bundler を使います。

```sh
bundle install
bundle exec rake spec
```

`rake spec` は RSpec、RuboCop、`danger plugins lint` を実行します。テストには Git リモートが設定された clone を使ってください。ファイル変更時にテストを再実行するには、`bundle exec guard` を使います。

GitHub Actions の `CI` ワークフローは `main` への push、`main` 向け Pull Request、手動実行で同じタスクを実行します。
