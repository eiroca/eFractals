# eFractals

Single-window Object Pascal GUI app that renders fractal images. Entry point: `src/eFractals.dpr`.

## Build and verify

- `lazbuild src/eFractals.lpi` from the repo root (~2 s). No tests, linter, formatter, or CI exist; a clean compile is the verification bar.
- Clean rebuild: `lazbuild -B src/eFractals.lpi`. Build modes: `lazbuild --bm=Debug src/eFractals.lpi` (range/overflow/stack checks) and `--bm=Release`.
- Hints are baseline: unused `Sender` parameters and engine units listed but unused in `.dpr`.
- Output defaults to the ignored `src/eFractals/eFractals` and `src/eFractals/lib/`. If you set `BUILD_PATH`, add a trailing separator; paths concatenate it as `$Env(BUILD_PATH)eFractals\...`.
- This is a GUI app: running it needs a desktop, and there is no CLI/headless mode.
- Delphi project: `src/eFractals.dproj` targets Win32. Use the Lazarus project for local verification.

## Layout

- `src/lib/` — rendering engines, no forms. All derive from `TOffscreenGraphic` in `uGraph.pas`, which owns `bitmap: TBitmap` and `Clear`.
  - `uLand` (landscapes), `uIFS` (forest IFS), `uLeaf` (leaf/tree), `uDLA` (diffusion-limited aggregation), `uBrownian` (Brownian terrain).
- `src/gui/FMain.pas` — main window and menu dispatch. `FormCreate` creates `land1`, `land2`, `dla`; handlers create other generators and assign their `bitmap` to `iImg.Picture`.
- `src/gui/FConf.pas` — landscape settings dialog; `FMain.Configure1Click` copies values into `TLand2Graphic` and sets the global `RandSeed`.
- `src/ext/FAboutGPL.pas` — reusable GPL about dialog.
- New engine: add `uXxx.pas` in `src/lib`, subclass `TOffscreenGraphic`, register it in the `.dpr` uses clause, `.lpi` `<Units>`, and `.dproj` `<DCCReference>`, then add a handler in `FMain`.

## Cross-IDE gotchas

- Every form has two resources: `.dfm` (Delphi/VCL) and `.lfm` (Lazarus/LCL). `.pas` selects one with `{$IFnDEF FPC} {$R *.dfm} {$ELSE} {$R *.lfm}`. Keep both in sync: a `.lfm` + `.pas` rename still builds under Lazarus but leaves `.dfm` referencing a missing handler.
- New units must follow the existing portability pattern: `{$IFDEF FPC} {$MODE DELPHI}{$H+} {$ENDIF}` plus the Windows vs `LCLIntf, LCLType` `uses` switch.
- The Lazarus build passes `-dBorland -dVer150 -dDelphi7 -dCompiler6_Up -dPUREPASCAL`; code must compile under FPC's Delphi mode with those legacy defines.
- Don't hand-edit ignored/generated files: `src/backup/`, `src/gui/backup/`, `src/ext/backup/`, `src/eFractals/` (build output), and `src/eFractals.lps` (IDE session).
