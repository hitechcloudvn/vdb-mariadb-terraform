#!/usr/bin/env bash
# Install the HiTechCloud Terraform provider from its GitHub release into the implied
# local filesystem mirror (~/.terraform.d/plugins). The provider is not published on
# registry.terraform.io. The zip is verified against the release SHA256SUMS.
#
# usage: scripts/install-provider.sh [version] [plugins-dir]
set -euo pipefail

version="${1:-1.3.1}"
plugins="${2:-$HOME/.terraform.d/plugins}"
os="$(uname -s | tr '[:upper:]' '[:lower:]')"
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) echo "unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

base="https://github.com/hitechcloudvn/terraform-provider-hitechcloud/releases/download/v${version}"
zip="terraform-provider-hitechcloud_${version}_${os}_${arch}.zip"
sums="terraform-provider-hitechcloud_${version}_SHA256SUMS"
dest="${plugins}/registry.terraform.io/hitechcloudvn/hitechcloud/${version}/${os}_${arch}"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
curl -sSfL -o "$work/$zip" "$base/$zip"
curl -sSfL -o "$work/$sums" "$base/$sums"
(cd "$work" && grep " ${zip}\$" "$sums" | sha256sum -c -)

mkdir -p "$dest"
unzip -o -q "$work/$zip" -d "$dest"
chmod +x "$dest"/terraform-provider-hitechcloud_v*
echo "installed hitechcloudvn/hitechcloud ${version} into ${dest}"
