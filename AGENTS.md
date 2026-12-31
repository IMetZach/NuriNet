# Agent notes — NuriNet

## Project

- **Repository:** `github.com/IMetZach/NuriNet`
- **Role:** suite front door. Product page and Discussions for every NuriNet app. Application code lives in the app repositories.
- **Bible:** [NuriMeta](https://github.com/IMetZach/NuriMeta). Names, license, versioning, and packaging live there.
- **License:** GPL-3.0-or-later. The text is the root `LICENSE` file. Do not relicense this repository in a changelog or docs change.
- **Changelog:** root `CHANGELOG.md`. Running-log rules are below and in [CONTRIBUTING.md](CONTRIBUTING.md).

NuriNet is not a Go module. Do not add `go.mod`, application source, or a `VERSION` file here.

## Changelog (running log)

`CHANGELOG.md` is the curated list of notable changes to this repository. Keep it in [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) form.

1. Keep `## [Unreleased]` at the top.
2. When a pull request changes what a reader of this repository would notice, add a short bullet under Unreleased in that same pull request. Group bullets as Added, Changed, Deprecated, Removed, Fixed, or Security.
3. Write for people. Summarize the notable difference. Do not paste git logs, merge commits, or file lists.
4. Edit the file by hand. Do not generate it from commits, tags, or GitHub Releases.
5. This repository has no tags yet. Leave notable history under Unreleased until the first tag. When a version is tagged, move the Unreleased bullets under a new dated heading at the top (`## [YY.MM] - YYYY-MM-DD` for a suite version) and start a fresh Unreleased section.
6. A workflow may read `CHANGELOG.md`. It must not rewrite, replace, regenerate, or delete the file.

## How to work here

- Keep the README as the product page. Conversation about any suite app belongs in [Discussions](https://github.com/IMetZach/NuriNet/discussions).
- Follow the NuriMeta bible before renaming anything or changing license, versioning, or packaging notes.
- Do not change application repositories from this tree. Open those repositories for app work.
- Do not tag or publish a release unless the owner asks.
- Record a notable change in `CHANGELOG.md` in the same pull request.

## Cloud Agent install

`.cursor/environment.json` runs `.cursor/install.sh`. That script installs Go, clones sibling repositories when they are missing, and builds NuriMat and NuriX when those trees can compile. NuriNet itself has no build.
