# Release Playbook

## Prerequisites
- Branch protections in place for `main` and `development`.
- Required checks configured and green on `development`.

## Steps
1. Create `release/x.y` from `development`.
2. Announce a freeze window for 7 to 14 days and call for testing.
3. Only allow fixes and docs into `release/x.y` during the freeze.
4. Ensure all required checks pass across the matrix.
5. Complete the Manual Sanity Checklist in `docs/checklists/manual-sanity.md`.
6. Merge `release/x.y` into `main` using a merge commit.
7. Tag `main` with `vX.Y.0`.
8. Generate release notes from merged PRs and publish.
9. Back merge `main` into `development`.
10. Create the next milestone and open a tracking issue.

## Hotfixes
- Branch from `main` as `hotfix/x.y.z`.
- Patch, review, run required checks, then merge back to `main` and tag `vX.Y.Z`.
- Backport as needed and merge into `development`.
