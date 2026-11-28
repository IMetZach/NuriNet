#!/usr/bin/env bash
# Idempotent Cloud Agent install for the NuriNet suite.
# NuriMat and NuriX are the terminal apps. NuriMeta is the naming bible.
# NuriNet itself has no Go module yet.
set -euo pipefail

GO_VERSION=1.26.11
GO_SHA256=9849f4e04ee35303714e34fbc3ac8ab44ea3e448a95aa182f91e3b9b79c710ec

if ! /usr/local/go/bin/go version 2>/dev/null | grep -q "go${GO_VERSION} "; then
  tmp="$(mktemp)"
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o "$tmp"
  echo "${GO_SHA256}  ${tmp}" | sha256sum -c -
  sudo rm -rf /usr/local/go
  sudo tar -C /usr/local -xzf "$tmp"
  rm -f "$tmp"
fi
sudo ln -sfn /usr/local/go/bin/go /usr/local/bin/go
sudo ln -sfn /usr/local/go/bin/gofmt /usr/local/bin/gofmt
export PATH="/usr/local/go/bin:${PATH}"

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
parent="$(dirname "$root")"

# Single-repo agents clone the siblings. Multi-repo agents already have them.
for repo in NuriMeta NuriMat NuriX; do
  dest="${parent}/${repo}"
  if [ ! -d "${dest}/.git" ]; then
    git clone "https://github.com/IMetZach/${repo}.git" "$dest"
  fi
done

# Warm the module cache. Tests and builds stay out of install.
for repo in NuriMat NuriX; do
  if [ -f "${parent}/${repo}/go.mod" ]; then
    (cd "${parent}/${repo}" && go mod download)
  fi
done
