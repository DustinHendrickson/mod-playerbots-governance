# mod-playerbots Governance and Release Process

This repository defines branch strategy, PR and review policy, stabilization windows, release cadence, and required checks for `mod-playerbots`. It is designed to prevent unvetted code from landing in `main` while keeping development fast.

## Branches
- `main`: always releasable. Only receives tested, approved merges from `release/*` branches.
- `development`: default branch for feature work. Accepts PRs from short-lived branches.
- `release/x.y`: temporary stabilization branches cut from `development` for 7 to 14 day test windows.

## Quick links
- [Governance](GOVERNANCE.md)
- [Contributing Guide](CONTRIBUTING.md)
- [Release Playbook](RELEASE_PLAYBOOK.md)
- [Security Policy](SECURITY.md)
- [DCO](DCO)

## Bootstrap
Use [`scripts/gh-bootstrap.sh`](scripts/gh-bootstrap.sh) to configure labels and example branch protections with GitHub CLI.

## License
See [LICENSE](LICENSE).
