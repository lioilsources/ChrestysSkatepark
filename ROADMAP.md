# ROADMAP — ChrestysSkatepark

RattleRamp: tabletová kioskní skate hra pro bar U Chřestýše (Flutter + Flame, k tomu webový port Babylon.js)

Rozdíl mezi plánem a skutečným stavem k **31. 12. 2026**, ověřeno proti hlavní větvi repa. Co z repa ověřit nejde, je označené „neověřeno“.

## Stav

- Stav: udržované (M0–M2 hotové, vydávání do obchodů rozjeté, web F0–F4 hotový)
- Poslední commit 2026-12-19
- Sdílené balíčky: žádost o hodnocení; chybí Ol1n Pass, telemetrie

## Zbývá

- [ ] M3 Leaderboard + replay: DB, deterministický replay, attract loop, iniciály, Dnes/Týden/Vždy, trik dne, VS mód (`zdroj: Prompts/00-RATTLERAMP_PLAN.md §10`, v kódu nenalezeno)
- [ ] M4 Kiosk + admin: pinning (Android lock-task, iPad Guided Access), idle reset, admin PIN, export CSV, odměna dne; ladicí panel je zatím bez PINu (`zdroj: plán §10, rattleramp/CLAUDE.md`)
- [ ] M5 Polish: zvuk, particle efekty, branding, 15s tutorial v attract loopu, týdenní test na tabletu v baru (`zdroj: plán §10`)
- [ ] Otevřené otázky pro Olina: konkrétní tablet, jeden „save“ za jízdu, provoz odměny dne, fixní vs. relativní mřížka po testu s lidmi z baru (`zdroj: plán §11`, neověřeno, zda už zodpovězeno)
- [ ] Obchody: App Store/Play listing, screenshoty a review prompt jsou v repu; stav podání neověřen (`zdroj: fastlane/metadata, git log 2026-11/12`)

## Údržba

Po milníku odškrtni hotové, doplň nové a oprav datum. Podrobnosti patří do plánů, tady je jen výtah.
