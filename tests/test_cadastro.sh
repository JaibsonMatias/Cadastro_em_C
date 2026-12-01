#!/usr/bin/env bash
set -euo pipefail
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
gcc -Wall -Wextra -Wpedantic -std=c11 Cadastro.c -o "$workdir/cadastro"
printf 'Cliente Exemplo\ncliente@example.com\n123\n0\n1\n123\n0\n' | "$workdir/cadastro" > "$workdir/output.txt"
grep -q 'Nome: Cliente Exemplo' "$workdir/output.txt"
grep -q 'Email: cliente@example.com' "$workdir/output.txt"
grep -q 'CPF: 123' "$workdir/output.txt"
