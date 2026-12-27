# 🎵 ARA 5417 · Cronista · Música para Crianças

[![CI](https://github.com/allyxzs/ara5417/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5417/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5417/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5417/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5417/)

## Sobre
Agent local-first e trilíngue para **Música para Crianças** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🎵 Mapa de música para crianças
- 🎵 Diário de música para crianças
- 🎵 Perguntas sobre música para crianças
- 🎵 Próximos passos em música para crianças

## Print
![ARA 5417 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5417 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5417.cr` with specs in `spec/ara5417_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
