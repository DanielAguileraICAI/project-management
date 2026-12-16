#!/bin/sh
# Update the live page: rebuild, copy ProjectManagement.html and push with the classroom account.
set -e
cd "$(dirname "$0")"
node ../pm-site-src/build.js
cp ../ProjectManagement.html index.html
mkdir -p orig && rsync -a --delete ../orig/ orig/   # original exam pictures the page links to
git add -A index.html README.md .nojekyll publish.sh 404.html theory summary practice orig
if git diff --cached --quiet; then echo "No changes."; exit 0; fi
git commit -m "Update page $(date +%Y-%m-%d)"
gh auth switch -h github.com -u DanielAguileraICAI
trap 'gh auth switch -h github.com -u DforDaniel' EXIT
git push -u origin main
echo "Live in about a minute: https://danielaguileraicai.github.io/project-management/"
