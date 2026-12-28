# 🏘️ ARA 5767 · Chronicler · Neighborhood Memory

[![CI](https://github.com/allyxzs/ara5767/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5767/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5767/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5767/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5767/)

## About
A local-first, trilingual memory agent for **Neighborhood Memory** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- 🏘️ Neighborhood Memory map
- 🏘️ Neighborhood Memory diary
- 🏘️ Neighborhood Memory questions
- 🏘️ Neighborhood Memory next steps

## Screenshot
![ARA 5767 screenshot](docs/screenshot.png)

## Demo
![ARA 5767 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: keep originals safe and respect privacy and rights over family archives.

## Development
Crystal is the primary language: the tested core lives in `src/ara5767.cr` with specs in `spec/ara5767_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
