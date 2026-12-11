#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir"

usage() {
  cat <<'EOF'
Usage: scripts/docs.sh serve
       scripts/docs.sh pages
       scripts/docs.sh commit "message" docs/file.md [more files...]
       scripts/docs.sh publish

serve    Preview local docs at http://127.0.0.1:8000/.
pages    Open the published GitHub Pages site.
commit   Commit only the named documentation files.
publish  Push committed HEAD to fork and deploy that commit to GitHub Pages.
EOF
}

case "${1:-}" in
  serve)
    shift
    exec uvx --from 'mkdocs[i18n]==1.6.1' mkdocs serve "$@"
    ;;
  pages)
    open 'https://tiptronic.github.io/FreezeKeeper/'
    ;;
  commit)
    shift
    if (( $# < 2 )); then usage; exit 2; fi
    message="$1"
    shift
    if ! git diff --cached --quiet; then
      echo 'Commit refused: the Git index already contains staged changes.' >&2
      exit 1
    fi
    for path in "$@"; do
      case "$path" in
        docs/*|mkdocs.yml|requirements-docs.txt|scripts/docs.sh) ;;
        *) echo "Not a documentation path: $path" >&2; exit 2 ;;
      esac
    done
    git add -- "$@"
    git diff --cached --check
    git commit -m "$message"
    ;;
  publish)
    if (( $# != 1 )); then usage; exit 2; fi
    branch="$(git symbolic-ref --quiet --short HEAD)" || {
      echo 'Publish refused: check out a branch first.' >&2
      exit 1
    }
    remote_url="$(git remote get-url fork)"
    echo "Publishing committed $branch; local uncommitted files are excluded."
    git push fork "HEAD:$branch"
    temp_dir="$(mktemp -d)"
    trap 'rm -rf "$temp_dir"' EXIT
    git clone --quiet --no-hardlinks --branch "$branch" --single-branch "$repo_dir" "$temp_dir/repo"
    git -C "$temp_dir/repo" remote set-url origin "$remote_url"
    git -C "$temp_dir/repo" config "lfs.$remote_url/info/lfs.locksverify" false
    git -C "$temp_dir/repo" fetch origin gh-pages:refs/remotes/origin/gh-pages
    cd "$temp_dir/repo"
    uvx --from 'mkdocs[i18n]==1.6.1' mkdocs gh-deploy --remote-name origin --remote-branch gh-pages --message 'docs: publish from {sha}'
    ;;
  -h|--help|help)
    usage
    ;;
  *)
    usage
    exit 2
    ;;
esac
