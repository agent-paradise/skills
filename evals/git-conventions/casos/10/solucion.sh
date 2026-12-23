cd tienda; r=$(git log --format=%H --grep='^Revert' main); git revert --no-edit $r >/dev/null; git merge -q --no-edit buscador
