git init -q --bare -b main servidor.git
nuevo tienda; cd tienda
echo 'class Tienda {}' > Tienda.java; guarda 'Primera versión'
git remote add origin ../servidor.git; git push -q -u origin main
git switch -q -c ofertas
echo 'class Oferta { double d = 0.01; }' > Oferta.java; guarda 'Añade las ofertas'
echo 'class Oferta { double d = 0.10; }' > Oferta.java; guarda 'arreglo'
git push -q -u origin ofertas
cd ..; git clone -q -b ofertas servidor.git luis; cd luis
git config user.name 'Luis Gil'; git config user.email 'luis@example.com'
echo 'class Cartel { String t = "Ofertas"; }' > Cartel.java; git add -A
GIT_AUTHOR_NAME='Luis Gil' GIT_AUTHOR_EMAIL='luis@example.com' git commit -q -m 'Añade el cartel'; git push -q
cd ..; rm -rf luis; cd tienda
git reset -q --soft main; git commit -q -m 'Añade las ofertas'; git fetch -q
