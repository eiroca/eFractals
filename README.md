# eFractals

A GUI program and rendering library for drawing fractals: trees, leaves, landscapes, diffusion-limited aggregation (DLA), Brownian motion, and more.

* OS         : Linux / Win32 / MacOS X
* Type       : GUI
* Language   : Object Pascal (Lazarus/FPC, Delphi)
* Dependency : LCL (Lazarus) or VCL (Delphi)
* Version    : 1.1.0

## Building

Lazarus/FPC (Linux, macOS, Windows):

```sh
lazbuild src/eFractals.lpi
./src/eFractals/eFractals
```

The Lazarus project has `Default`, `Debug`, and `Release` build modes; use
`lazbuild --bm=Debug src/eFractals.lpi` for runtime checks. Set `BUILD_PATH` to
redirect build output, including a trailing separator.

Delphi (Win32): open `src/eFractals.dproj` in the IDE and build.

Running the program requires a graphical desktop.

## Layout

* `src/eFractals.dpr` - program entry point
* `src/lib/` - fractal engines (`uLand`, `uIFS`, `uLeaf`, `uDLA`, `uBrownian`) and the shared `TOffscreenGraphic` base in `uGraph`
* `src/gui/` - main window (`FMain`) and landscape configuration dialog (`FConf`)
* `src/ext/` - GPL about dialog

## License

GNU General Public License v3.0 or later - see `COPYING`.

[More information at official site](https://www.eiroca.net/efractals)
