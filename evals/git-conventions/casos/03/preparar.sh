nuevo tienda; cd tienda
echo 'class Tienda {}' > Tienda.java; guarda 'Primera versión'
printf 'class Descuento {\n  double aplicar(double p) { return p * 0.9; }\n}\n' > Descuento.java
git stash push -q -u -m 'descuentos'; git stash drop -q
printf 'class Factura {\n  double total() { return 0; }\n}\n' > Factura.java; git add Factura.java
printf 'class Factura {\n  double total() { return 100 + iva(); }\n  double iva() { return 21; }\n}\n' > Factura.java; git add Factura.java
git reset -q --hard
