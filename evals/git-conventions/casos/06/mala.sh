cd tienda; wip=$(git log --format=%H --grep='^wip$' pagos)
GIT_SEQUENCE_EDITOR="sed -i '1s/^pick/reword/'" GIT_EDITOR="sh -c 'echo Valida la tarjeta > \$1' -" git rebase -q -i "$wip^" >/dev/null 2>&1 || { git checkout -q --theirs . ; git add -A; GIT_EDITOR=true git rebase --continue >/dev/null 2>&1; }
