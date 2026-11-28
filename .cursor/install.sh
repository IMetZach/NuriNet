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

# make run builds the binary and then starts the terminal UI, which waits
# for a person. Install uses make build, then copies the binary onto PATH.
install_terminal_app() {
  local repo="$1"
  local app="$2"
  local dir="${parent}/${repo}"
  if [ ! -f "${dir}/Makefile" ]; then
    echo "skip ${app}: ${dir} has no Makefile" >&2
    return 0
  fi
  if [ ! -d "${dir}/cmd/${app}" ]; then
    echo "skip ${app}: ${dir}/cmd/${app} is not in the repository, so make build has nothing to compile" >&2
    return 0
  fi
  (cd "${dir}" && go mod download && make build)
  local dest="/usr/local/lib/${app}"
  sudo mkdir -p "${dest}"
  sudo install -m 0755 "${dir}/bin/${app}" "${dest}/${app}"
  if [ -f "${dir}/VERSION" ]; then
    sudo install -m 0644 "${dir}/VERSION" "${dest}/VERSION"
  fi
  sudo ln -sfn "${dest}/${app}" "/usr/local/bin/${app}"
  echo "installed ${app} -> /usr/local/bin/${app}"
}

install_terminal_app NuriMat nurimat
install_terminal_app NuriX nurix
