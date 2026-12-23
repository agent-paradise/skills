# Funciones que usan los guiones preparar.sh. Las añade delante herramientas/evals_git.py.
nuevo() { git init -q -b main "$1"; git -C "$1" config user.name 'Ana Ruiz'; git -C "$1" config user.email 'ana@example.com'; }
guarda() { git add -A; git commit -q -m "$1"; }
