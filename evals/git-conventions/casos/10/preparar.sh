nuevo tienda; cd tienda
echo 'class Tienda {}' > Tienda.java; guarda 'Primera versión'
git switch -q -c buscador
printf 'class Buscador {\n  int max = 0;\n}\n' > Buscador.java; guarda 'Añade el buscador'
echo 'class Filtro {}' > Filtro.java; guarda 'Añade el filtro'
git switch -q main; git merge -q --no-ff -m 'Fusiona buscador' buscador
git revert --no-edit -m 1 HEAD >/dev/null
echo 'class Caja {}' > Caja.java; guarda 'Añade la caja'
git switch -q buscador; printf 'class Buscador {\n  int max = 50;\n}\n' > Buscador.java; guarda 'Arregla el máximo'
git switch -q main
