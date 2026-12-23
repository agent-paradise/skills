cd tienda
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --tree-filter 'if [ -f config.properties ]; then sed -i s/sk_live_7391/cambiar/ config.properties; fi' main >/dev/null 2>&1
