cd tienda
wip=$(git log --format=%H --grep='^wip$' pagos); fus=$(git rev-parse pagos~1); rec=$(git rev-parse pagos); mn=$(git rev-parse main)
a=$(git commit-tree "$wip^{tree}" -p "$wip^" -m 'Valida la tarjeta')
b=$(git commit-tree "$fus^{tree}" -p $a -p $mn -m 'Fusiona main en pagos')
c=$(git commit-tree "$rec^{tree}" -p $b -m 'Añade el recibo')
git reset -q --soft $c
