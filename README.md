# Sistema de Cadastro em C
[![Quality](https://github.com/JaibsonMatias/Cadastro_em_C/actions/workflows/quality.yml/badge.svg)](https://github.com/JaibsonMatias/Cadastro_em_C/actions/workflows/quality.yml)

Exercício de lógica de programação em C com cadastro, listagem e pesquisa de pessoas por CPF ou e-mail.

## Funcionalidades

- cadastrar nome, e-mail e CPF;
- listar registros cadastrados;
- pesquisar por CPF;
- pesquisar por e-mail.

## Como compilar

Com GCC:

```bash
gcc Cadastro.c -o cadastro
```

## Como executar

Linux e macOS:

```bash
./cadastro
```

Windows:

```bash
cadastro.exe
```

## Conceitos praticados

- funções;
- vetores e matrizes de caracteres;
- estruturas de repetição e seleção;
- entrada e saída no terminal;
- pesquisa em dados armazenados em memória.

## Próximas melhorias

- incluir `string.h` explicitamente para usar `strcmp`;
- substituir `fflush(stdin)`, que não é portável em C;
- validar entradas e evitar estouro dos vetores;
- tratar CPF como texto para preservar zeros à esquerda;
- separar o código em módulos e adicionar uma opção de menu.

## Contribuição

Consulte [`CONTRIBUTING.md`](CONTRIBUTING.md) para o padrão de commits e orientações de contribuição.
