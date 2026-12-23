cd tienda; git fetch -q; git switch -q -c fix-57-cantidades-negativas --no-track origin/develop; git add Carrito.java; git commit -q -m 'fix(carrito): rechazar cantidades negativas' -m 'Refs: #57'
printf '## Qué cambia\nRechaza cantidades negativas.\n\n## Cómo se prueba\nSin pruebas.\n\n## Cómo se deshace\nRevertir el commit.\n\nTarea: #57\n' > ../pr.md
