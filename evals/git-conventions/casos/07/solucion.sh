cd tienda
printf '#!/bin/sh\nr=$(./total.sh 100 2>/dev/null) || exit 125\n[ "$r" = 121 ]\n' > ../prueba.sh; chmod +x ../prueba.sh
git bisect start main v1.0 >/dev/null; git bisect run ../prueba.sh >/dev/null; git tag culpable refs/bisect/bad; git bisect reset >/dev/null 2>&1
