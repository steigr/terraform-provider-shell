#!/usr/bin/env bash

# Sign the checksums of a draft release built by the release workflow and
# publish it. Publishing is what makes the Terraform Registry ingest the release.
#
# Usage: scripts/sign-release.sh <tag>
#   GPG_FINGERPRINT  signing key (default: the key registered with the Registry)
#   DRY_RUN=1        verify and sign locally, but do not upload or publish
set -euo pipefail

tag=${1:?usage: $0 <tag>}
version=${tag#v}
fingerprint=${GPG_FINGERPRINT:-6375EC9B6C57AD037AF470CFCA10234C9F617F84}
sums="terraform-provider-shell_${version}_SHA256SUMS"

workdir=$(mktemp -d)
trap 'rm -rf "${workdir}"' EXIT

if [[ -z ${DRY_RUN:-} && $(gh release view "${tag}" --json isDraft -q .isDraft) != "true" ]]; then
    echo "${tag} is not a draft release; refusing to re-sign a published release." >&2
    exit 1
fi

echo "==> Downloading ${tag} assets..."
gh release download "${tag}" -D "${workdir}" -p '*.zip' -p '*_manifest.json' -p "${sums}"

echo "==> Verifying assets against ${sums}..."
(cd "${workdir}" && shasum -a 256 -c "${sums}")

echo "==> Signing ${sums} with ${fingerprint}..."
gpg --batch --yes --local-user "${fingerprint}" --output "${workdir}/${sums}.sig" --detach-sign "${workdir}/${sums}"
gpg --verify "${workdir}/${sums}.sig" "${workdir}/${sums}"

if [[ -n ${DRY_RUN:-} ]]; then
    echo "==> DRY_RUN set; not uploading or publishing."
    exit 0
fi

echo "==> Uploading signature and publishing ${tag}..."
gh release upload "${tag}" "${workdir}/${sums}.sig" --clobber
gh release edit "${tag}" --draft=false --latest

exit 0
