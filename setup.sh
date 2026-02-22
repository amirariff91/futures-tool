#!/bin/sh
set -e
export GIT_AUTHOR_NAME="Amir Ariff"
export GIT_AUTHOR_EMAIL="amirariff91@gmail.com"
export GIT_COMMITTER_NAME="Amir Ariff"
export GIT_COMMITTER_EMAIL="amirariff91@gmail.com"

git -C /tmp/futures-tool add -A
git -C /tmp/futures-tool commit -m "feat: initial futures trading dashboard"

# Create GitHub repo and push
gh repo create futures-tool --public --description "Live futures trading dashboard" -y 2>/dev/null || true
git -C /tmp/futures-tool remote add origin https://amirariff91:${GITHUB_CLASSIC_PAT}@github.com/amirariff91/futures-tool.git 2>/dev/null || true
git -C /tmp/futures-tool branch -M main
git -C /tmp/futures-tool push -u origin main --force
echo "DONE"
