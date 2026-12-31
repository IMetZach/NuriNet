# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
NuriNet has no version tags yet. Until the first tag, notable changes stay under Unreleased. Suite apps use the `YY.MM` scheme in [NuriMeta versioning](https://github.com/IMetZach/NuriMeta/blob/main/docs/versioning.md). This repository is the suite front door and does not publish a binary.

## [Unreleased]

### Added

- A running `CHANGELOG.md` in Keep a Changelog form, with this Unreleased section summarizing the repository from the first commit through the merged pull requests.
- `AGENTS.md` and `CONTRIBUTING.md`, which record how to keep that log: edit the file by hand, put notable work under Unreleased, and leave the file alone in any workflow.
- A Cloud Agent environment (`.cursor/environment.json` and `.cursor/install.sh`) that installs Go, clones NuriMeta, NuriMat, and NuriX when they are missing, and downloads those modules. ([#2](https://github.com/IMetZach/NuriNet/pull/2))
- The repository itself: a short README, a GPL-3.0 `LICENSE`, and a Go-oriented `.gitignore`. (`01adcfa`)

### Changed

- The README now points at the changelog and at the notes for keeping that running log.
- The Cloud Agent install builds the terminal apps with `make build` and puts each binary on `PATH`. NuriX is skipped while `cmd/nurix` is missing from that repository. ([#3](https://github.com/IMetZach/NuriNet/pull/3))
- The README is the suite product page: NuriX, NuriMat, NuriWire, and SoriPulse, the shared feel, Discussions on this repository, and NuriMeta for names and rules. ([#1](https://github.com/IMetZach/NuriNet/pull/1))

[Unreleased]: https://github.com/IMetZach/NuriNet/commits/main
