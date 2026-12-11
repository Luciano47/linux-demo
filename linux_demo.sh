#!/usr/bin/env bash
# linux_demo.sh — Demonstração de comandos Linux seguros
# Mostra pwd, ls, date, uname, df resumido e cria/remove um arquivo temporário.
# Como rodar: bash linux_demo.sh

set -u

echo "🐧 Demonstração de comandos Linux"
echo "================================="

echo
echo "📍 1) pwd — pasta atual:"
pwd

echo
echo "📂 2) ls — arquivos da pasta atual (resumo):"
ls -1 | head -n 10
total=$(ls -1 | wc -l)
echo "   (total de itens visíveis: $total)"

echo
echo "📅 3) date — data e hora agora:"
date "+   %d/%m/%Y %H:%M:%S"

echo
echo "💻 4) uname — sistema e arquitetura:"
uname -srm

echo
echo "💾 5) df — espaço em disco (resumo da raiz):"
df -h / | tail -n 1 | awk '{print "   total:", $2, "| usado:", $3, "| livre:", $4, "| uso:", $5}'

echo
echo "📝 6) Arquivo temporário: criar, ler e remover"
tmp="$(mktemp)"
echo "Olá, Linux! Arquivo criado pela demonstração." > "$tmp"
echo "   Criado: $tmp"
echo "   Conteúdo: $(cat "$tmp")"
rm -f "$tmp"
if [ ! -e "$tmp" ]; then
  echo "   Removido com sucesso ✅"
else
  echo "   ⚠️  Não consegui remover o arquivo temporário."
  exit 1
fi

echo
echo "✅ Demonstração concluída sem alterar nada do sistema."
