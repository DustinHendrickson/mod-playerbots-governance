#!/usr/bin/env bash
set -euo pipefail

# This is here to document GH labels and protections we can add to make things more streamlined.
# Bootstrap labels and example protections using GitHub CLI.
# Requirements.
#  - gh CLI authenticated with repo access.
#  - Run from the target repository root.

REPO=${1:-""}
if [[ -z "${REPO}" ]]; then
  echo "Usage: scripts/gh-bootstrap.sh owner/name"
  exit 1
fi

echo "Configuring labels..."
gh label create "type:feature"    -c "#0366d6" -d "Feature work"    -R "$REPO" || true
gh label create "type:bug"        -c "#d73a4a" -d "Bug fix"         -R "$REPO" || true
gh label create "type:chore"      -c "#cfd3d7" -d "Chore"           -R "$REPO" || true
gh label create "type:docs"       -c "#0e8a16" -d "Documentation"   -R "$REPO" || true
gh label create "risk:low"        -c "#ededed" -d "Low risk"        -R "$REPO" || true
gh label create "risk:medium"     -c "#fbca04" -d "Medium risk"     -R "$REPO" || true
gh label create "risk:high"       -c "#d93f0b" -d "High risk"       -R "$REPO" || true
gh label create "needs:tests"     -c "#5319e7" -d "Needs tests"     -R "$REPO" || true
gh label create "needs:repro"     -c "#1d76db" -d "Needs reproduction" -R "$REPO" || true
gh label create "llm:disclosed"   -c "#b60205" -d "LLM code disclosed" -R "$REPO" || true

echo "You must configure branch protections in the repo settings or via API."
echo "Example protections to set manually."
cat <<'EOF'
- Protect main and development.
- Require status checks to pass.
- Require two approvals.
- Dismiss stale reviews on new commits.
- Disallow direct pushes to protected branches.
EOF
