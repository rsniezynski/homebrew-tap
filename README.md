# rsniezynski/homebrew-tap

## Boop

A build of [rsniezynski/Boop](https://github.com/rsniezynski/Boop), which uses the
[rsniezynski/savannakit](https://github.com/rsniezynski/savannakit) editor fork.

```sh
brew install --cask rsniezynski/tap/boop
```

Use the full name. `brew install --cask boop` installs the upstream app instead.

The app is ad-hoc signed. The cask removes the quarantine attribute after install
so that Gatekeeper opens it.

### Publish a new version

1. Commit and push your changes in `~/dev/Boop`.
2. Run `bin/release-boop`. It builds a Release app, creates a GitHub release on
   rsniezynski/Boop, updates `Casks/boop.rb`, and pushes this repo.
3. Run `brew update && brew upgrade --cask rsniezynski/tap/boop`.

The script needs a full Xcode install and an authenticated `gh`.
