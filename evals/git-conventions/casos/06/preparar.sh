nuevo tienda; cd tienda
printf 'class Pago {\n  int plazos = 1;\n}\n' > Pago.java; guarda 'Primera versión'
git switch -q -c pagos
printf 'class Pago {\n  int plazos = 3;\n}\n' > Pago.java; guarda 'Permite tres plazos'
echo 'class Tarjeta {}' > Tarjeta.java; guarda 'wip'
git switch -q main
printf 'class Pago {\n  int plazos = 2;\n}\n' > Pago.java; guarda 'Permite dos plazos'
git switch -q pagos; git merge -q main >/dev/null 2>&1 || true
printf 'class Pago {\n  int plazos = 3;\n  int minimo = 2; // acordado con Luis\n}\n' > Pago.java; git add -A; git commit -q -m 'Fusiona main en pagos'
echo 'class Recibo {}' > Recibo.java; guarda 'Añade el recibo'
