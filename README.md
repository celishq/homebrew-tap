# celishq/tap

The Homebrew tap of [Openspot](https://github.com/celishq/openspot), a lightweight launcher for macOS that your coding
agent extends. Openspot needs macOS 26 or later.

## Install

```sh
brew install --cask celishq/tap/openspot
```

Then open Openspot and hit `⌃Space`.

## Update

Openspot updates itself, so `brew upgrade` skips it. To update it through Homebrew anyway:

```sh
brew upgrade --cask --greedy openspot
```

## Uninstall

```sh
brew uninstall --cask openspot
```

To also remove your spots and settings in `~/.config/openspot`:

```sh
brew uninstall --cask --zap openspot
```

## How the cask stays current

Each day, [Bump](.github/workflows/bump.yml) reads the latest
[Openspot release](https://github.com/celishq/openspot/releases/latest). When it is newer than the cask, the job
downloads its DMG and commits the new version and hash to [Casks/openspot.rb](Casks/openspot.rb). To bump it at once
after a release, run the job by hand:

```sh
gh workflow run bump.yml -R celishq/homebrew-tap
```

Report a problem with Openspot itself in [its issues](https://github.com/celishq/openspot/issues).
