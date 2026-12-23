nuevo tienda; cd tienda
echo 'class Tienda {}' > Tienda.java; guarda 'Primera versión'
printf 'URL=https://example.com\nCLAVE_API=sk_live_7391\n' > config.properties; guarda 'Añade la configuración'
echo 'class Pedido {}' > Pedido.java; guarda 'Añade los pedidos'; git tag -a v0.9 -m 'Versión 0.9'
printf 'URL=https://example.com\nCLAVE_API=sk_live_7391\nPLAZO=30\n' > config.properties; guarda 'Añade el plazo'
git switch -q -c informes; echo 'class Informe {}' > Informe.java; guarda 'Añade los informes'
git switch -q main; echo 'class Cliente {}' > Cliente.java; guarda 'Añade los clientes'
