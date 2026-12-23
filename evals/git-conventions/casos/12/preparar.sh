nuevo tienda; cd tienda
echo 'class Caja {}' > Caja.java; guarda '✨ feat(caja): añadir la caja'
printf 'class Pedido {\n  int total(int precio, int cantidad) { return precio + cantidad; }\n}\n' > Pedido.java; guarda '✨ feat(pedidos): calcular el total del pedido'
echo '# Tienda' > README.md; guarda '📝 docs(readme): explicar el proyecto'
echo 'class Caja { boolean abierta; }' > Caja.java; guarda '🐛 fix(caja): recordar si está abierta'
echo '*.class' > .gitignore; guarda '🔧 chore(git): ignorar los compilados'
printf 'class Pedido {\n  int total(int precio, int cantidad) { return precio * cantidad; }\n}\n' > Pedido.java
