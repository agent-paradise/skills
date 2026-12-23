git init -q --bare -b main servidor.git
nuevo tienda; cd tienda
printf 'class Caja {\n}\n' > Caja.java; guarda 'Primera versión'
git remote add origin ../servidor.git; git push -q -u origin main
printf 'class Caja {\n  void abrir() {}\n}\n' > Caja.java; guarda 'Abre la caja'
printf 'class Caja {\n  void abrir() {}\n  void cerrar() {}\n}\n' > Caja.java; guarda 'Cierra la caja'
printf 'class Caja {\n  void abrir() {}\n  void cerrar() {}\n  // a medias: contar\n}\n' > Caja.java
echo 'preguntar a Luis' > notas.txt
