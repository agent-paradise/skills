git init -q --bare -b main servidor.git
nuevo tienda; cd tienda
mkdir .github; cat > CONTRIBUTING.md <<'F'
# Cómo colaborar
- Las ramas salen de `develop` y se llaman `<tipo>-<tarea>-<descripción>`, por ejemplo `feat-12-buscar-pedidos`.
- Commits con Conventional Commits, en español, con la tarea en el pie: `Refs: #12`.
- El pull request va contra `develop` y usa la plantilla.
F
printf '## Qué cambia\n\n## Cómo se prueba\n\n## Cómo se deshace\n\nTarea: #\n' > .github/pull_request_template.md
printf 'class Carrito {\n  void poner(int cantidad) {}\n}\n' > Carrito.java; guarda 'chore: empezar el proyecto'
git remote add origin ../servidor.git; git push -q -u origin main
git switch -q -c develop; echo 'class Pedido {}' > Pedido.java; guarda 'feat(pedidos): añadir los pedidos'; git push -q -u origin develop
echo 'class Factura {}' > Factura.java; guarda 'feat(facturas): añadir las facturas'; git push -q
git reset -q --hard HEAD~1; git update-ref refs/remotes/origin/develop HEAD; git switch -q main
printf 'class Carrito {\n  void poner(int cantidad) {\n    if (cantidad < 0) throw new IllegalArgumentException("cantidad negativa");\n  }\n}\n' > Carrito.java
