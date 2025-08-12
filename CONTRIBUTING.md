# Contributing

Thank you for improving `mod-playerbots`. Read this end to end before opening a PR.

## Development flow
1. Create an issue describing the change.
2. Branch from `development`.
   - `feature/<issue-id>-<slug>` for new features.
   - `fix/<issue-id>-<slug>` for bug fixes.
   - `chore/<slug>` for non functional tasks.
3. Write tests. Prefer failing test first.
4. Ensure local build and smoke tests pass.
5. Open a PR into `development` and complete the template.

## Reviews
- At least two approvals are required, including one CODEOWNER.
- No self merge. Use merge queue if enabled.
- Rebase or merge as requested by reviewers. If a rebase changes content, request re review.

## LLM generated code
- You must check the disclosure box in the PR template.
- Provide prompts, test evidence, and manual validation notes.
- Expect heightened scrutiny.

## Coding standards
- All CI must pass.
- Keep functions small and focused. Avoid hidden side effects.
- Add logs for critical paths and failures.

## Commit style
- Conventional commits are recommended. Example. `feat(ai): add tactic selector` or `fix(commands): handle null player`.
- Sign your commits using DCO. See DCO file. (We probably don't need DCO, but I'll leave it here and we can decide)

## Getting help
Open a discussion or join the community channel.
