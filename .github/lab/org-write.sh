#!/usr/bin/env bash
# Org simulado do laboratório: grava a pasta <P> do commit da fila na branch org-<TARGET>.
# uso: org-write.sh <pasta> <mensagem>   (env: TARGET, HEAD_SHA)
set -e
P=$1; MSG=$2
git config --global user.name lab-org
git config --global user.email lab-org@users.noreply.github.com
git fetch -q origin "org-$TARGET"
git worktree add -q /tmp/org "origin/org-$TARGET"
cd /tmp/org
git rm -rq --ignore-unmatch "$P"
git checkout "$HEAD_SHA" -- "$P" 2>/dev/null || true
git add -A "$P"
git commit -qm "$MSG ($HEAD_SHA)" --allow-empty
git push -q origin "HEAD:org-$TARGET"
echo "org-$TARGET agora com $P de ${HEAD_SHA:0:7}"
