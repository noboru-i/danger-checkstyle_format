# Repository guidelines

## Pull requests

- Never push directly to `main`. Create a branch from the latest `origin/main`, push that branch, and open a pull request against `main`.
- Follow `CONTRIBUTING.md`. Write the pull request title and description in English. Explain what changed, why, and how you verified it.
- Check CI results and review feedback before merging. Merge only through the pull request and only when the user explicitly asks you to do so.

## Publishing to RubyGems

- Never publish the gem from a pull request or a push to `main`.
- Start a release only with explicit approval. Tag a commit already merged into `main` with a new `vX.Y.Z` tag matching the gem version, then push that tag individually. Never reuse an existing tag or a published version for testing.
- Use RubyGems Trusted Publishing with repository `noboru-i/danger-checkstyle_format`, workflow `.github/workflows/release.yml`, and GitHub environment `release`. Do not store long-lived RubyGems API keys in GitHub Secrets.
- Before approving the publish job, verify the tagged commit, confirm that the release workflow matches the reviewed version, and check the test results and the artifact's SHA-256 checksum.
- Cancel runs that no longer need approval. If publishing fails, check whether the version is already on RubyGems before retrying.
