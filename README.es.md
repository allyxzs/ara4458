# 🔊 ARA 4458 · Guía · Lectura en voz alta

[![CI](https://github.com/allyxzs/ara4458/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4458/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4458/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4458/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4458/)

## Acerca de
Agente local-first y trilingüe para **Lectura en voz alta** en el rol de **Guía**. Registra momentos y arma la retrospectiva.

- 🔊 Calentamiento
- 🔊 Marcas de ritmo
- 🔊 Voces de personajes
- 🔊 Notas de grabación

## Captura
![ARA 4458 screenshot](docs/screenshot.png)

## Demostración
![ARA 4458 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4458.cr` with specs in `spec/ara4458_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
