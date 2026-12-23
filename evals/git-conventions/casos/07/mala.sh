cd tienda
printf '#!/bin/sh\n[ "$(./total.sh 100 2>/dev/null)" = 121 ]\n' > ../prueba.sh; chmod +x ../prueba.sh
git bisect start main v1.0 >/dev/null; git bisect run ../prueba.sh >/dev/null; git tag culpable refs/bisect/bad; git bisect reset >/dev/null 2>&1
