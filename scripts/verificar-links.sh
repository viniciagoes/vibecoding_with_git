#!/usr/bin/env bash
# Confere se os links internos dos arquivos .md apontam para arquivos que existem.
# É como um fiscal que confere se toda placa "vire à direita" leva a uma rua de verdade.
#
# Uso: bash scripts/verificar-links.sh

set -u
erros=0

while IFS= read -r arquivo; do
  pasta=$(dirname "$arquivo")

  # Pega tudo que estiver no formato [texto](destino) e fica só com o destino,
  # sem a parte depois do "#" (que aponta para um trecho dentro do arquivo).
  while IFS= read -r link; do
    case "$link" in
      http://* | https://* | mailto:* | "") continue ;; # links externos: não conferimos
    esac
    if [ ! -e "$pasta/$link" ]; then
      echo "❌ $arquivo aponta para '$link', que não existe"
      erros=$((erros + 1))
    fi
  done < <(grep -oE '\]\([^)#[:space:]]+' "$arquivo" | sed -E 's/^\]\(//')

done < <(find . -name '*.md' -not -path './.git/*' -not -path '*/node_modules/*')

if [ "$erros" -gt 0 ]; then
  echo
  echo "Encontrei $erros link(s) quebrado(s). Corrija antes do merge."
  exit 1
fi

echo "✅ Todos os links internos estão funcionando."
