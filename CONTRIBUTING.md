# Contributing

The manifests in `bucket/` are generated. YapYap's release workflow writes
them from each release's `SHA256SUMS` with
[`scripts/src/release/scoop.ts`](https://github.com/vascoguita/yapyap/blob/master/scripts/src/release/scoop.ts)
and opens a pull request here: a stable release updates `yapyap` and
`yapyap-beta`, a beta only `yapyap-beta`. To change what a manifest says,
change that generator in [YapYap](https://github.com/vascoguita/yapyap),
where it is tested; an edit made only here is overwritten by the next
release. The manifests have no `checkver` or `autoupdate`, since the release
workflow updates them.

Changes to this repository itself, such as its workflows or documents, follow
YapYap's rules:

- Every change goes through a pull request; `master` takes no direct pushes.
- Commits are [signed](https://docs.github.com/authentication/managing-commit-signature-verification)
  and follow [Conventional Commits](https://www.conventionalcommits.org/), and
  so does the pull request title.
- Pull requests merge with a merge commit once the required checks pass.

## Checks

| Check                   | What it does                                                                                            |
| ----------------------- | ------------------------------------------------------------------------------------------------------- |
| `CI result`             | Scoop's own bucket tests, Prettier on everything but the manifests, and a real install of each manifest |
| `Conventional PR title` | The pull request title follows Conventional Commits                                                     |
| `Analyze (actions)`     | CodeQL on the workflows                                                                                 |
| SonarQube Cloud         | Its quality gate                                                                                        |
| OpenSSF Scorecard       | Rates the repository on every push to `master` and weekly                                               |

Scoop's bucket tests come from a pinned release of
[Scoop](https://github.com/ScoopInstaller/Scoop) and run in Windows
PowerShell and PowerShell 7: every file's style (CRLF in the working tree,
which `.gitattributes` gives, a final newline, no trailing whitespace or
tabs), and each changed manifest against Scoop's schema. The install job
installs Scoop with its own installer, pinned by commit, then installs each
manifest on an x64 and an arm64 runner, which checks each architecture's
download against its SHA-256, and uninstalls it.

To run the formatting check locally (Node.js and pnpm versions are pinned in
`.nvmrc` and `package.json`):

```sh
pnpm install
pnpm exec prettier --check .
```

[Renovate](https://docs.renovatebot.com/), run by YapYap's workflow, keeps the
pinned actions and tools up to date. Releases happen in YapYap, never here.

## OpenSSF Scorecard checks below 10

Scorecard (`scorecard.yml`) rates the repository on every push to `master`
and weekly. These checks stay below 10 on purpose or for now, as in YapYap,
and their alerts stay open rather than being dismissed:

- **Code-Review:** YapYap has one maintainer, so pull requests are not
  approved by a second person. Every change still goes through a pull
  request with the required checks. A required approving review would
  block all merging until there is a second maintainer.
- **Branch-Protection:** the `master` ruleset requires a pull request,
  signed commits and the required checks, and forbids force pushes and
  deletion. It does not require approvals, dismiss stale reviews or code
  owner review, for the reason above.
- **Fuzzing:** the repository holds two generated manifests and its
  workflows, no code that parses input, so there is nothing to fuzz.
  YapYap's own property tests cover the generator.
- **CII-Best-Practices:** the OpenSSF Best Practices badge is YapYap's; this
  bucket has none of its own.
- **Maintained:** the repository is younger than 90 days.

## Repository settings

Merge commits only (squash and rebase disabled), auto-merge allowed, head
branches deleted after merge, secret scanning with push protection, and
private vulnerability reporting. Issues are off: they go to YapYap. The
`master` ruleset lives in [`.github/rulesets/master.json`](.github/rulesets/master.json);
after changing it, apply it:

```sh
id=$(gh api repos/vascoguita/scoop-yapyap/rulesets --jq '.[] | select(.name=="master") | .id')
gh api -X PUT "repos/vascoguita/scoop-yapyap/rulesets/$id" --input .github/rulesets/master.json
```
