# Compatibility Matrix

| Status | Notes |
|---|---|
| Stable | Runs on real hardware without issues, passes all [docs/HARDWARE_TESTS.md](docs/HARDWARE_TESTS.md) |
| Unstable | Runs on real hardware without issues, passes all hardware tests.<br>Potential compatibility issues for certain games when recompiling `.py` sources for Ren'Py 8.5.3 |
| Experimental | Runs on real hardware with issues, fails to pass some hardware tests |
| Unstable Experimental | Runs on real hardware with issues, fails to pass some hardware tests.<br>Potential compatibility issues for certain games when recompiling `.py` sources for Ren'Py 8.5.3 |
| Unsupported | Either does not run on real hardware at all, or is effectively unplayable. |
| Untested | Untested, may not run on real hardware at all |

## Engine Generations

| Ren'Py | Python | Status | Notes |
|---|---|---|---|
| 8.5.x | 3.12 | **Experimental** | Ren'Py 8.5.3 runs on the Switch 2 (GLES 3.2 on nouveau) |
| 8.0–8.4 | 3.9 / 3.12 | **Experimental** | Tested on hardware. The importer accepts them with a warning. |
| 7.x | 2.7 | **Unstable Experimental** | The importer's `--recompile` exports a game with `.rpy` sources for Ren'Py 8.5.3.<br>Requires using [unrpa](https://github.com/Lattyware/unrpa) and [unrpyc](https://github.com/CensoredUsername/unrpyc) on a game you own to generate its `.rpy` sources if not present.<br>It is recommended that you delete leftover `.rpyc` prior to recompilation if this method is used.  |
| ≤ 6.99.14.3 | 2.x | **Unstable Experimental** | Same as 7.x, but less reliable the older the game. A game on SDK 6.99.10 has been tested successfully. |
| ≤ 6.99.9 | 2.x | **Untested** | Theoretically same as 7.x, but less reliable the older the game. No games using these SDK versions have been tested. |

## Games

| Game | Source | Ren'Py | Status | Tested on | Notes |
|---|---|---|---|---|---|
| **Undisclosed** | itch.io | 8.5.2 | **Experimental** | Switch 2<br>Docked + Handheld | Game exit causes crash, otherwise appeared to work without issue.<br>Only tested to first few lines of dialogue. |
| **Undisclosed** | Steam | 8.5.0 | **Experimental** | Switch 2<br>Docked + Handheld | Long time to boot with no indication of loading. Game exit causes crash, otherwise appeared to work without issue.<br>Only tested to first few lines of dialogue. |
| **Undisclosed** | Steam | 8.5.0 | **Experimental** | Switch 2<br>Docked + Handheld | Game exit causes crash, otherwise appeared to work without issue.<br>However, was not tested for very long. |
| **Undisclosed** | Steam | 8.0.3 | **Experimental** | Switch 2<br>Docked + Handheld | Game exit causes crash, otherwise appeared to work without issue. |
| **Undisclosed** | Steam | 6.99.10 | **Experimental** | Switch 2<br>Docked + Handheld | Used `unrpa` and `unrpyc` to generate `.rpy` sources, deleted original `.rpyc` sources, then imported with `--recompile`.<br>Game exit causes crash, otherwise appeared to work without issue. |
| The Question | Ren'Py SDK | 8.5.3 | **Experimental** | Switch<br>Handheld + Applet | Also launched from the importer's export (`games/the-question`, run 9). The loader then crashed after the return (SDL timer thread, see run 9). Music plays without stutter (run 21). Saves, suspend, touch not yet checked on hardware |

## Loader features

| Feature | Status |
|---|---|
| Controller normalisation, mapping, remapping, persistence | Implemented, host-tested, **hardware unverified** |
| Virtual cursor, touch readout | Implemented, host-tested (cursor math), **hardware unverified** |
| Emergency recovery combo | Implemented, host-tested, **hardware unverified** |
| Suspend / resume / reconnect input reset | Implemented, host-tested (engine), **hardware unverified** |
| Embedded Python 3.12.8 runtime + self-test | Builds and links; packaging host-tested, **hardware unverified** |
| Ren'Py 8.5.3 engine in the runtime | Builds and links, **hardware unverified** |
| Controller bridge into Ren'Py | Desktop test 24/24 with the official engine, **hardware unverified** |
| Game launch from the library, per-game saves and logs | Implemented, **hardware unverified** |
| Live2D, 3D models (GLTFModel) | Unsupported (no Switch libraries) |
| In-game loader overlay | Not implemented (Milestone 6); the button shows a notice |
| Importer (`importer/rsl_import.py`, macOS) | Implemented, host-tested (25 tests); its export of The Question launched on hardware (run 9). See `docs/IMPORTER.md` |
