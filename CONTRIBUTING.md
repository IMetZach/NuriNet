# Contributing

NuriNet is the suite front door: the product page and [Discussions](https://github.com/IMetZach/NuriNet/discussions) for every app. Application code lives in each app's own repository. Names, license, versioning, and packaging rules live in [NuriMeta](https://github.com/IMetZach/NuriMeta).

This repository is GPL-3.0-or-later. See [LICENSE](LICENSE). Do not change the license in a changelog or docs pull request.

## Changelog

`CHANGELOG.md` is a running log of notable changes. It follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

- Put new notable changes under `## [Unreleased]`, grouped as Added, Changed, Deprecated, Removed, Fixed, or Security.
- Write for people reading this repository. Describe what changed for them.
- Update the changelog in the same pull request as the change it records.
- NuriNet has no version tags yet. Leave entries under Unreleased until the first tag. When a version is tagged, move those entries under a dated heading at the top and open a new Unreleased section.
- Edit the file by hand. Do not generate it from commits.
- A GitHub Actions workflow, script, or release job must not overwrite, regenerate, or delete `CHANGELOG.md`. This repository currently has no workflows. Any workflow added later stays read-only toward this file.

## Pull requests

- Open the pull request against `main`.
- Keep the change to this repository's docs, Cloud Agent install, and changelog unless the owner asks for more. Leave `LICENSE` as it is on `main`.
- Do not add `go.mod` or application source here. Suite Go modules live in the app repositories and share one major.minor `go` line, documented in [NuriMeta conventions](https://github.com/IMetZach/NuriMeta/blob/main/docs/conventions.md#go-version).
- Do not tag a release from a documentation pull request.

## Talk

Questions and ideas about any NuriNet app belong in [Discussions](https://github.com/IMetZach/NuriNet/discussions) on this repository.
