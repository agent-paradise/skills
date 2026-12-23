nuevo tienda; cd tienda
printf 'class Carrito {\n  int max = 5;\n}\n' > Carrito.java; guarda 'Primera versión'
git switch -q -c carrito
printf 'class Carrito {\n  int max = 10;\n}\n' > Carrito.java; guarda 'Sube el máximo'
printf 'class Carrito {\n  int max = 10;\n  int min = 1;\n}\n' > Carrito.java; guarda 'Añade el mínimo'
git switch -q -c cupones
echo 'class Cupon {}' > Cupon.java; guarda 'Añade los cupones'
printf 'class Cupon {\n  int valor;\n}\n' > Cupon.java; guarda 'Da valor al cupón'
git switch -q main; git merge -q --squash carrito >/dev/null; git commit -q -m 'Carrito (#12)'
printf 'class Carrito {\n  int max = 20;\n  int min = 1;\n}\n' > Carrito.java; guarda 'Dobla el máximo'
git switch -q cupones
