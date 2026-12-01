# KyrboForge Homebrew Tap

Install KyrboForge command-line tools on macOS with Homebrew. Both packages support Apple Silicon and Intel.

| Formula | Command | Upstream project |
| --- | --- | --- |
| `kyrboforge/tap/binloom` | `binloom` | [Binloom](https://github.com/KyrboForge/binloom) |
| `kyrboforge/tap/aoc-toolkit` | `aoc` | [AoC Toolkit](https://github.com/KyrboForge/aoc-toolkit) |

## Install

```sh
brew install kyrboforge/tap/binloom
brew install kyrboforge/tap/aoc-toolkit
```

The AoC Toolkit formula currently installs a prerelease.

## Upgrade

```sh
brew update
brew upgrade kyrboforge/tap/binloom
brew upgrade kyrboforge/tap/aoc-toolkit
```

## Maintain

Formulae live in `Formula/`. To update a package, use the URLs and SHA-256
checksums from the same upstream GitHub release for both macOS architectures.
Open a pull request so CI can check formula style, audit, installation, and
the installed CLI on Apple Silicon and Intel.
