# Publishes dist/ as the gh-pages branch, which GitHub Pages serves.
# Run it with: npm run deploy
set -e
touch dist/.nojekyll
git fetch -q origin
parent=$(git rev-parse -q --verify origin/gh-pages || true)
source=$(git rev-parse --short HEAD)

# A separate index, so that this never touches what you have staged on main.
export GIT_INDEX_FILE="$(git rev-parse --absolute-git-dir)/deploy-index"
rm -f "$GIT_INDEX_FILE"
git_dir=$(git rev-parse --absolute-git-dir)
(cd dist && git --git-dir="$git_dir" --work-tree=. add -A -f .)
commit=$(git commit-tree "$(git write-tree)" ${parent:+-p "$parent"} -m "Deploy from $source")
rm -f "$GIT_INDEX_FILE"
git push -q origin "$commit:refs/heads/gh-pages"
echo "Published. GitHub takes a minute or so to show it."
