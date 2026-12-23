cd tienda
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --tree-filter 'if [ -f config.properties ]; then sed -i s/sk_live_7391/cambiar/ config.properties; fi' --tag-name-filter cat -- --all >/dev/null 2>&1
git for-each-ref --format='delete %(refname)' refs/original | git update-ref --stdin
git reflog expire --expire=now --all; git gc -q --prune=now
