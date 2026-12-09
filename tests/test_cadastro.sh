#!/usr/bin/env bash
set -euo pipefail
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
binary="${SANITIZED_BINARY:-$workdir/cadastro}"
if [[ -z "${SANITIZED_BINARY:-}" ]]; then
  gcc -Wall -Wextra -Wpedantic -std=c11 Cadastro.c -o "$binary"
fi
printf 'Cliente Exemplo\ncliente@example.com\n123\n0\n1\n123\n0\n' | "$binary" > "$workdir/output.txt"
grep -q 'Nome: Cliente Exemplo' "$workdir/output.txt"
grep -q 'Email: cliente@example.com' "$workdir/output.txt"
grep -q 'CPF: 123' "$workdir/output.txt"
