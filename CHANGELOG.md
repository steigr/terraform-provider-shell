## 1.8.8 (Unreleased)

NOTES:

* Document the release process in the README.
* Point the README at the `steigr/shell` Registry provider.
* Add a changelog for the 1.8.x releases.

## 1.8.7 (December 11, 2026)

NOTES:

* Releases are built by GitHub Actions as unsigned drafts and signed locally with `scripts/sign-release.sh`; the signing key is no longer needed in CI.
* Fix the release workflow: replace the removed GoReleaser `--rm-dist` flag with `--clean` and update all actions, pinned by commit SHA.

## 1.8.6 (December 11, 2026)

SECURITY:

* Build with Go 1.27.5, fixing GO-2026-7038 (`encoding/json`).

## 1.8.5 (December 11, 2026)

SECURITY:

* Build with Go 1.26.12, fixing GO-2026-7051 and GO-2026-6859 (`net/http`).
* Update `golang.org/x/net` to v0.65.0, fixing GO-2026-7052 and GO-2026-7051.

IMPROVEMENTS:

* Update `terraform-plugin-sdk` to v2.41.1 and other dependencies.

## 1.8.4 (November 6, 2026)

SECURITY:

* Build with Go 1.26.10, fixing 22 vulnerabilities in the Go standard library (`crypto/x509`, `crypto/tls`, `net/http`, `net/url` and others).
* Update `golang.org/x/net` to v0.62.0, `golang.org/x/text` to v0.43.0 and `google.golang.org/grpc` to v1.85.0, fixing GO-2026-6617, GO-2026-6612, GO-2026-6611, GO-2026-6603, GO-2026-5026, GO-2026-5970, GO-2026-6443, GO-2026-6348, GO-2026-6061 and GO-2026-4762.

NOTES:

* Release artifacts are signed with a new RSA key (`CA10234C9F617F84`), registered with the Terraform Registry.

## 1.8.3 (October 12, 2025)

BUG FIXES:

* `shell_script`: allow changing `lifecycle_commands` or `interpreter` together with `environment`, `sensitive_environment` or `working_directory`.

## 1.8.2 (October 12, 2025)

IMPROVEMENTS:

* Update `terraform-plugin-sdk` to v2.38.1 and other dependencies.
* Replace the deprecated GoReleaser `archives.format` setting with `archives.formats`.

## 1.8.1 (July 4, 2025)

IMPROVEMENTS:

* Update dependencies.

## 1.8.0 (April 8, 2025)

First release of this fork, published to the Terraform Registry as `steigr/shell`. Earlier versions were released as `scottwinkler/shell`.

FEATURES:

* **New Resource:** `shell_sensitive_script`
* **New Data Source:** `shell_sensitive_script`

IMPROVEMENTS:

* Upgrade to `terraform-plugin-sdk` v2.
* Rename the Go module to `github.com/steigr/terraform-provider-shell`.
* Add `terraform-registry-manifest.json` and update the GoReleaser configuration for Registry publishing.
