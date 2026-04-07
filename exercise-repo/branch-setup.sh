#!/usr/bin/env bash
# branch-setup.sh
# Run from inside the exercise-repo/ directory.
# Creates all 14 session branches for the Playwright course exercise repo.
#
# Usage:
#   cd exercise-repo
#   chmod +x branch-setup.sh
#   ./branch-setup.sh
#
# After this script completes:
#   git remote add origin https://github.com/YOUR_USERNAME/playwright-course-exercises.git
#   git push --all

set -euo pipefail

echo "==> Initialising git repository..."
git init
git add .
git commit -m "chore: initial scaffold (main branch)"

echo "==> Creating session-00-starter..."
git checkout -b session-00-starter
# Remove login.spec.ts if it was accidentally included in initial commit.
# session-00-starter has NO test files — learners write their first test from scratch.
if [ -f tests/login.spec.ts ]; then
  git rm tests/login.spec.ts
  git commit -m "chore: session-00-starter — bare scaffold, no test files"
fi
echo "    session-00-starter created"

echo "==> Creating session-00-complete..."
git checkout -b session-00-complete
# Add the login test — this is what learners produce at the end of Session 0.
git add tests/login.spec.ts
git commit -m "feat(session-00): add login test against Swag Labs"
echo "    session-00-complete created"

# Sessions 01-06: starter branches from previous complete, complete as stubs.
# Creates: session-01-starter, session-01-complete ... session-06-starter, session-06-complete
for i in 01 02 03 04 05 06; do
  prev=$((10#$i - 1))
  prev_padded=$(printf "%02d" $prev)

  echo "==> Creating session-${i}-starter (from session-${prev_padded}-complete)..."
  git checkout "session-${prev_padded}-complete"
  git checkout -b "session-${i}-starter"
  git commit --allow-empty -m "chore: session-${i}-starter checkpoint"
  echo "    session-${i}-starter created"

  echo "==> Creating session-${i}-complete (stub — content added in Phase 3/4/5)..."
  git checkout -b "session-${i}-complete"
  git commit --allow-empty -m "chore: session-${i}-complete stub"
  echo "    session-${i}-complete created"
done

echo ""
echo "==> Branch setup complete. Branches created:"
git branch --list | sort

echo ""
echo "==> Next steps:"
echo "    1. Create a new GitHub repo: playwright-course-exercises"
echo "    2. Run: git remote add origin https://github.com/YOUR_USERNAME/playwright-course-exercises.git"
echo "    3. Run: git push --all"
echo "    4. Open the repo in GitHub Codespaces to verify the devcontainer works"
