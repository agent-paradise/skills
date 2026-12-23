nuevo tienda; cd tienda
echo 'Tienda' > README.md; echo 21 > iva.txt
bueno='base=$1; iva=$(cat iva.txt); echo $(( base + base * iva / 100 ))'
printf '#!/bin/sh\n%s\n' "$bueno" > total.sh; chmod +x total.sh; guarda 'Primera versión'; git tag v1.0
for n in $(seq 1 24); do
  echo "nota $n" >> cambios.txt
  case $n in
    11) printf '#!/bin/sh\n# en obras\nif then\n' > total.sh;;
    14) printf '#!/bin/sh\n# redondeo\n%s\n' "$bueno" > total.sh;;
    17) printf '#!/bin/sh\n# redondeo\nbase=$1; iva=$(cat iva.txt); echo $(( base + base / 100 * (iva - iva %% 10) ))\n' > total.sh;;
    20) printf '#!/bin/sh\n# total con IVA\nbase=$1; iva=$(cat iva.txt); echo $(( base + base / 100 * (iva - iva %% 10) ))\n' > total.sh;;
  esac
  guarda "Ajuste $n"
done
echo 'Tienda de Ana' > README.md
