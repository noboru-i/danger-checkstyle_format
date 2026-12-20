# このリポジトリの作業ルール

## 変更は Pull Request で進める

- `main` に直接 push しない。最新の `origin/main` を起点に作業ブランチを作り、そのブランチを push して `main` 宛ての Pull Request（PR）を作成する。
- PR に変更内容と検証結果を記載する。CI とレビューを確認し、PR 経由でマージする。エージェントはユーザーの明示指示なしにマージしない。

## RubyGems への公開

- 通常の PR や `main` への push では gem を公開しない。公開は、明示承認のもと `main` に取り込まれたコミットに gem の版と一致する新しい `vX.Y.Z` タグを付け、個別に push して開始する。公開済みの版やタグを検証に再利用しない。
- `.github/workflows/release.yml` は GitHub Environment `release` を使用する。RubyGems の Trusted Publisher は `noboru-i/danger-checkstyle_format` / `release.yml` / `release`。長期の RubyGems API キーを GitHub Secrets に追加しない。
- 公開ジョブを承認する前に、タグのコミット、公開ワークフローがレビュー済みの内容と一致すること、テスト結果と成果物の SHA-256 を確認する。不要な承認待ちの実行はキャンセルする。公開に失敗した場合は、再実行の前に RubyGems 上で対象版の有無を確認する。
