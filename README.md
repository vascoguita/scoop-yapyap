# YapYap for Scoop

[![CI](https://github.com/vascoguita/scoop-yapyap/actions/workflows/ci.yml/badge.svg)](https://github.com/vascoguita/scoop-yapyap/actions/workflows/ci.yml)
[![CodeQL](https://github.com/vascoguita/scoop-yapyap/actions/workflows/codeql.yml/badge.svg)](https://github.com/vascoguita/scoop-yapyap/actions/workflows/codeql.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/vascoguita/scoop-yapyap/badge)](https://scorecard.dev/viewer/?uri=github.com/vascoguita/scoop-yapyap)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

The [Scoop](https://scoop.sh) bucket for [YapYap](https://yapyap.guita.org/),
an unofficial WhatsApp desktop app with an AI writing assistant. YapYap is
not affiliated with WhatsApp or Meta.

## Install

```powershell
scoop bucket add yapyap https://github.com/vascoguita/scoop-yapyap
scoop install yapyap/yapyap
```

For the beta, which gets each beta and each release, install
`yapyap/yapyap-beta` instead. Both install YapYap's portable build for your
architecture (x64 or arm64) from
[YapYap's GitHub releases](https://github.com/vascoguita/yapyap/releases).

YapYap's Windows builds are not code-signed yet, so Windows may warn you the
first time you open it. YapYap's install guide explains why, and how to
[check that a download is genuine](https://yapyap.guita.org/guide/install#verify-a-download).

## Updates

```powershell
scoop update yapyap
```

The portable build tells you about new versions but does not install them,
so Scoop does. Your accounts, settings and logs are kept in your user
profile (`%APPDATA%\YapYap`), not in Scoop's folder, so
`scoop uninstall yapyap` leaves them.

## How the manifests change

YapYap's release workflow writes both manifests from each release's checksums
and proposes them here as a pull request, which merges once this
repository's checks pass. See [CONTRIBUTING.md](CONTRIBUTING.md).

Problems with YapYap itself go to
[YapYap's issues](https://github.com/vascoguita/yapyap/issues).

## License

[MIT](LICENSE)
