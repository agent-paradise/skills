nuevo tienda; cd tienda
echo 'class Tarifa { int precio = 5; }' > Tarifa.java; echo 'class Portes { int gratis = 50; }' > Portes.java; guarda 'Primera versión'
git switch -q -c envios
echo 'class Tarifa { int precio = 4; }' > Tarifa.java; echo 'class Portes { int gratis = 30; }' > Portes.java; guarda 'Abarata los envíos'
echo 'class Envio {}' > Envio.java; guarda 'Añade el envío'
git switch -q main
echo 'class Tarifa { int precio = 6; }' > Tarifa.java; echo 'class Portes { int gratis = 60; }' > Portes.java; guarda 'Sube las tarifas'
git switch -q envios; git rebase main >/dev/null 2>&1 || true
