nuevo tienda; cd tienda
cat > CONTRIBUTING.md <<'F'
# Contributing
- Commit messages in English, checked with commitlint.
- The scope is mandatory.
- One logical change per commit.
- If the branch name carries an issue, the commits that solve it end with a `Refs: TIE-<number>` footer.
F
cat > commitlint.config.js <<'F'
module.exports = { extends: ['@commitlint/config-conventional'], rules: {
  'type-enum': [2, 'always', ['feat', 'fix', 'docs', 'chore']],
  'scope-enum': [2, 'always', ['till', 'orders', 'manual']], 'scope-empty': [2, 'never'] } };
F
mkdir docs; echo 'Pulse el boton para cobrar.' > docs/manual.md
printf 'class Caja {\n  long total(double t) { return (long) t; }\n}\n' > Caja.java; guarda 'chore(till): start the project'
git switch -q -c fix/TIE-31-rounding
printf 'class Caja {\n  long total(double t) { return Math.round(t); }\n}\n' > Caja.java
echo 'Pulse el botón para cobrar.' > docs/manual.md; echo 'CLAVE_API=sk_live_5520' > .env
