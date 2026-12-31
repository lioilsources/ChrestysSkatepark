# ChrestysSkatepark

## Účel
Tabletová kioskní skate hra RattleRamp pro bar U Chřestýše vedle skateparku: 2D U-rampa, triky se táhnou jako vzory na mřížce 3×3 a puštění se časuje na coping. Flutter + Flame app (iOS, Android, macOS) a webový port v Babylon.js. Podrobnosti o appce a gramatice triků: `rattleramp/CLAUDE.md`.

## Build a test
```
cd rattleramp && flutter pub get && flutter analyze --no-fatal-infos && flutter test   # gate (CI)
cd rattleramp && flutter run -d macos            # nebo android / ios
cd rattleramp && dart run tool/dump_vectors.dart # po změně lib/core/ → commitni babylon/test/golden/
cd babylon && npm ci && npm test && npm run lint && npm run build   # web
```
CI: `ci.yml` (analyze, test, debug buildy), `web.yml` (golden diff + web build na GitHub Pages `/play/`), `release-{android,ios,macos}.yml` z Distribution.

## Mapa
- `rattleramp/` — Flutter app. `lib/core/` čistý Dart (deterministická simulace jízdy, parser triků, skóre), `lib/game/` Flame, `lib/ui/` obrazovky, `assets/tricks.json` definice triků, `tool/` generátory (sprity, screenshoty, vektory).
- `babylon/` — TypeScript port pravidel (`src/rules/`) + render (`src/game/`, `src/ui/`); `babylon/test/golden/` jsou referenční vektory z Dartu. Postup portu: `docs/babylon.md`, `babylon/PORT.md`.
- `docs/` — GitHub Pages: úvod, privacy, support, `babylon.md`.
- `fastlane/metadata/` — texty obchodů (cs, en-US); screenshoty `rattleramp/tool/store_screenshots.sh`.
- `Prompts/00-RATTLERAMP_PLAN.md` — designový plán (česky), milníky M0–M5.

## Invarianty
- Herní logika jen v `rattleramp/lib/core/`; stejná konfigurace + stejné vstupy = stejná jízda (žádné RNG ani hodiny v simulaci, replaye na tom stojí).
- Všechny konstanty pocitu jsou v `lib/core/ride_config.dart`; web je generuje (`babylon/scripts/gen-config.ts`), `config-sync.test.ts` hlídá shodu.
- Každá hrana mřížky má právě jednu třídu pohybu; `test/trick_parser_test.dart` ověřuje jednoznačnost parseru.
- Barvy palety jen přes gettery aktivního stylu (neon/comic/pixel), nikdy do `static final`.
- Žádný vlastní dialog hodnocení: rozhoduje `ol1n_liveops`, UI jen hlásí konec jízdy.
- Sprity se generují na SPARKu jen přes spark-broker (`rattleramp/tool/spritegen.py`).

## Kam dál
`rattleramp/CLAUDE.md`, `Prompts/00-RATTLERAMP_PLAN.md`, `docs/babylon.md`
