# Governance

## Roles
- **Maintainers**. Own releases, branch protection rules, and CODEOWNERS. Final call on disputes after seeking consensus.
- **Reviewers**. Approve PRs in their domain and enforce test and disclosure standards.

## Branch Strategy
- `main`. Protected and always releasable. Receives merges from `release/x.y` only. Versioned and tagged with SemVer.
- `development`. Protected and set as default. Accepts PRs from `feature/*`, `fix/*`, and `chore/*` branches.
- `release/x.y`. Cut every 2 or 4 weeks or as needed from `development`. Feature freeze. Only bug fixes and docs allowed.

## Cadence and Stabilization
- Cut `release/x.y` from `development` on a schedule. Freeze for 7 to 14 days or until proper testing is completed.
- Validation gates.
  - All CI jobs green.
  - Integration tests pass against the supported AzerothCore matrix.
  - Manual sanity checklist completed and signed off.
- Promote by merging `release/x.y` into `main`, tag `vX.Y.0`, publish notes, then back-merge `main` into `development` to capture any bug fixes in the release branch.

## Pull Requests into development
- Link an issue. If none exists, create one first.
- Complete the PR template.
- Ensure local build and minimal checks pass.
- Reviews.
  - Minimum two approvals.
- LLM generated code must be disclosed and accompanied by tests and manual validation notes. Undisclosed LLM code may be reverted.

## CI Required Checks
- We need to setup / verify any CI checks and tests like AC has.

## Security and Backports
- Security issues may be triaged privately. Patch via hotfix branch from `main`, tag `vX.Y.Z`, then backport.
- Support window. Last two minor releases.

## Decision Records
- Use lightweight ADRs for non-obvious design changes. Store in `docs/adr/`.
