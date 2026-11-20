#!/usr/bin/env bash
# Claude Code hooks call this: "pull" at session start, "push" at session end.
# It always exits 0, because a failed sync must never block a session; the
# next push carries anything this one missed.
cd "$(dirname "$0")" || exit 0
case "$1" in
  pull)
    git pull -q --rebase --autostash >/dev/null 2>&1
    ;;
  push)
    git add -A >/dev/null 2>&1
    if ! git diff --cached --quiet; then
      git commit -q -m "memory sync from $(hostname)" >/dev/null 2>&1
    fi
    git pull -q --rebase --autostash >/dev/null 2>&1
    git push -q >/dev/null 2>&1
    ;;
esac
exit 0
