cd tienda
for o in $(git fsck --no-reflogs --unreachable 2>/dev/null | awk '$2=="blob"{print $3}'); do
  if git cat-file -p $o | grep -q 'iva()'; then git cat-file -p $o > Factura.java; fi
  if git cat-file -p $o | grep -q 'class Descuento'; then git cat-file -p $o > Descuento.java; fi
done
