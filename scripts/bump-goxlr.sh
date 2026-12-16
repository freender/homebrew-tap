#!/usr/bin/env bash
# Point Casks/goxlr-utility.rb at goxlr-utility's latest release, taking the m1
# pkg's sha256 from the digest GitHub records for the release asset.
# Prints the new version when it changed the cask, nothing when it was current.
set -euo pipefail

repo="GoXLR-on-Linux/goxlr-utility"
cask="${CASK:-Casks/goxlr-utility.rb}"

tag="$(gh api "repos/${repo}/releases/latest" --jq .tag_name)"
version="${tag#v}"
if [[ ! "${version}" =~ ^[0-9]+(\.[0-9]+)+$ ]]; then
  echo "unexpected release tag: ${tag}" >&2
  exit 1
fi

current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "${cask}")"
if [[ "${current}" == "${version}" ]]; then
  exit 0
fi

asset="goxlr-utility-macos-${version}-m1.pkg"
digest="$(gh api "repos/${repo}/releases/tags/${tag}" \
  --jq ".assets[] | select(.name == \"${asset}\") | .digest")"
sha256="${digest#sha256:}"
if [[ ! "${sha256}" =~ ^[0-9a-f]{64}$ ]]; then
  echo "no sha256 digest for ${asset} in ${tag}" >&2
  exit 1
fi

sed -i.bak \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 \"[0-9a-f]*\"$/  sha256 \"${sha256}\"/" \
  "${cask}"
rm -f "${cask}.bak"
echo "${version}"
