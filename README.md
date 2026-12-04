<p align="center">
  <img src="app/launcher/icon.jpg" width="160" alt="rpynx">
</p>

<h1 align="center">rpynx2</h1>

<p align="center">
  <b>Play Ren'Py games on Switch 2</b><br>
  <sub>Unofficial homebrew. Not affiliated with Switch 1 rpynx, Ren'Py or Nintendo.<br/>
  Icon is modified from Love Ribbon, MIT licence does not apply to icon files. Will be removed at request of copyright holder.</sub>
</p>

A Nintendo Switch 2 homebrew loader (`.nro`) meant to run legally obtained, DRM-free Ren'Py
games from the SD card, with a first-class remappable controller system.

**Status: Experimental.**<br>Ren'Py 8.5.3 games run on a real Switch 2: they render with GLES 3.2,
play audio, save and load, and survive sleep. The graphical library with
covers and sending games over Wi-Fi from the importer are tested on a Switch 2, along with docked play and controller reconnect. See [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md) for Ren'Py engine compatibility and testing information.

## rpynx2 Changes

| Feature | Switch 1 | Switch 2 | Increase |
|---|---|---|---|
| Launcher Resolution | 1280x720@60hz | 1920x1080@120hz\* | **1.5x** Resolution, **2x** Framerate\* |
| Handheld Resolution | 1280x720 | 1920x1080 | **1.5x** Resolution |
| Docked Resolution | 1920x1080 | 3840x2160\*\* | **2x** Resolution |
| Max Texture Size | 4096x4096 | 8192x8192 | **4x** Pixel Count |
| Video Framerate\*\*\* | 30 | 60 | **2x** Framerate |
| Mouse Mode Support | No | Pending | **None** yet, only rpynx R-stick virtual cursor |

\* 120hz in handheld only, but currently unlikely to actually achieve >60hz without OC. 4K in launcher while docked is eventual goal.<br/>
\*\* Currently unverified<br/>
\*\*\* Video Framerate when `--optimize` is used

## Download

From the [latest release](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest); no need to build
anything yourself.

| File | What it is |
|---|---|
| [renpy-loader.nro](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest/download/renpy-loader.nro) | The loader: copy it to `switch/renpy-loader/` on the SD card |
| [renpy-runtime.nro](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest/download/renpy-runtime.nro) | Python and Ren'Py: copy it to `switch/renpy-loader/runtimes/` |
| [rpynx-importer-windows.exe](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest/download/rpynx-importer-windows.exe) | The importer for Windows |
| [rpynx-importer-macos-arm64.dmg](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest/download/rpynx-importer-macos-arm64.dmg) | The importer for Macs with Apple silicon: drag it to Applications |
| [rpynx-importer-python.zip](https://github.com/bloodrelatedgirlfriend/rpynx2/releases/latest/download/rpynx-importer-python.zip) | The importer as Python, for Linux and Intel Macs: `python3 rsl_import.py` |

Every release has every file; parts that did not change are the previous release's files, as
its notes say. `SHA256SUMS.txt` in each release has the checksums. The importer apps are not
signed: macOS asks to confirm (right-click, Open), Windows shows SmartScreen (More info, Run
anyway). How to install and import a game (original Switch 1 guide): [rpynx.nixentric.com](https://rpynx.nixentric.com/getting-started/install/).

Releases are made by [.github/workflows/release.yml](.github/workflows/release.yml) when a tag
`v<APP_VERSION>` is pushed.

## Quick use

### 1. Install, once

1. A Switch 2 that runs homebrew: kaiHEN and the Homebrew Menu.
2. On the SD card: `renpy-loader.nro` to `switch/renpy-loader/`, and `renpy-runtime.nro` to
   `switch/renpy-loader/runtimes/`.
3. Start rpynx with **full memory**: on the HOME menu, hold **R** while you open any **Switch 2 game** (kaiHEN does not launch from Switch 1 games), keep
   holding until the Homebrew Menu appears, then open rpynx2.

### 2. Import a game, on your computer

Before you start:

- **No need to unpack the game for Ren'Py 8 games.** Give the importer the game's folder, or its `.zip`, `.7z` or
  `.rar` as downloaded. It takes only what the Switch 2 needs: the `game/` folder (scripts,
  pictures, sound, `.rpa` archives). The Windows, Mac and Linux launchers, `renpy/` and `lib/`
  stay behind, because the Switch 2 runtime has its own engine. The original is never changed.
- **Tools it may want:** [7-Zip](https://www.7-zip.org/) for `.7z` and `.rar` only;
  [FFmpeg](https://ffmpeg.org/) for the cover, the video check and *Optimize*. A folder or a
  `.zip` needs neither. If `--decompile` or `--recompile` do not work normally, then use [unrpa](https://github.com/Lattyware/unrpa) and [unrpyc](https://github.com/CensoredUsername/unrpyc) to generate `.rpy` sources.
- **Optimize** (`--optimize`): turn it on when the report flags videos above 60 fps. They are
  re-encoded at 60 fps, same size, so they play smoothly on the console; nothing else is
  touched. When the report says `Switch performance: OK`, it is not needed.
- A **Ren'Py 7** game (Python 2): turn on *Recompile* (`--recompile`), so Ren'Py 8.5.3
  compiles its scripts on the console. This can be used on most games that you own via unrpa and unrpyc.

Then:

1. Open the importer and drop the game's folder or archive on its window. Read the report:
   the status, and anything that needs attention.
2. Choose where it goes: a **local directory**, the **SD card**, or **Switch 2 over Wi-Fi**. For Wi-Fi, open rpynx2 on
   the Switch, press **+**, choose **Add games over Wi-Fi**, and type the address it shows. Ensure that you have **90dns** or equivalent set up while using Wi-Fi, to prevent blacklist.json from blocking your entrypoint.
3. **Export.** Over Wi-Fi the Switch 2 shows a progress bar, then "*title* arrived".

Examples from the command line:

```bash
python3 rsl_import.py ~/Downloads/MyGame.zip --optimize --out ftp://192.168.1.20:5000
python3 rsl_import.py ~/Downloads/MyGame/game --optimize --out ftp://192.168.1.20:5000
python3 rsl_import.py ~/Downloads/MyGame/game --recompile --out ~/Downloads/MyGameRPYNX
```

### 3. Play

1. In the library, choose the game, press **A** for its details, then **Launch**.
2. **A** advances the story and chooses, **B** goes back, **X** hides the text box, **Y** shows
   the history, **L**/**R** roll back and forward, **ZR** held skips, **+** opens the game menu
   to save and load. Every button can be remapped (+ → *Controller settings*).
3. *Quit* in the game menu returns to the library. Saves stay on the SD card, per game. This is borked on Switch 2, and crashes consistently.
4. Buttons stopped working? Hold **+** and **−** together for 3 seconds: the default controls
   come back.

Full original Switch 1 guide: [rpynx.nixentric.com](https://rpynx.nixentric.com/).

## Compatible Engine Generations

| Ren'Py | Python | Status | Notes |
|---|---|---|---|
| 8.5.x | 3.12 | **Experimental** | Ren'Py 8.5.3 runs on the Switch 2 (GLES 3.2 on nouveau) |
| 8.0–8.4 | 3.9 / 3.12 | **Experimental** | Tested on hardware. The importer accepts them with a warning. |
| 7.x | 2.7 | **Unstable Experimental** | The importer's `--recompile` exports a game with `.rpy` sources for Ren'Py 8.5.3.<br>Requires using [unrpa](https://github.com/Lattyware/unrpa) and [unrpyc](https://github.com/CensoredUsername/unrpyc) on a game you own to generate its `.rpy` sources if not present.<br>It is recommended that you delete leftover `.rpyc` prior to recompilation if this method is used.  |
| ≤ 6.99.14.3 | 2.x | **Unstable Experimental** | Same as 7.x, but less reliable the older the game. A game on SDK 6.99.10 has been tested successfully. |
| ≤ 6.99.9 | 2.x | **Untested** | Theoretically same as 7.x, but less reliable the older the game. No games using these SDK versions have been tested. |

See [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md) for more information.

## Build it yourself (macOS Apple Silicon, Linux, or Windows with WSL 2)

Requires Docker. On macOS without Docker Desktop:

```bash
brew install colima docker
```

```bash
colima start --cpu 4 --memory 4 --vm-type vz
```

On Windows, build inside WSL 2 with Ubuntu: the scripts are POSIX shell and want a Linux file
system. Not tried yet on Windows; the same steps work on Linux.

```powershell
wsl --install -d Ubuntu
```

In the Ubuntu shell, Docker comes either from Docker Desktop for Windows (Settings → Resources
→ WSL integration: on for Ubuntu) or from Ubuntu itself:

```bash
sudo apt install docker.io git && sudo usermod -aG docker $USER
```

Clone the repository into the Linux home (`~/rpynx2`), not under `/mnt/c/`: files there are slow
to build from and lose their executable bits.

Then:

```bash
scripts/build.sh
```

Output: `dist/renpy-loader.nro`. The runtime (static CPython; first build ~10 min):

```bash
scripts/build.sh python
```

```bash
scripts/build.sh runtime
```

Add the Ren'Py engine (between `python` and `runtime`; ~5 min first time):

```bash
scripts/build.sh renpy
```

Output: `dist/renpy-runtime.nro`. Desktop integration test (official Ren'Py SDK + our bridge):

```bash
tests/integration/renpy_desktop/run.sh
```

The toolchain is `ouncebrew/libounce`
image (digest in `scripts/build.sh`). No Nintendo SDK files are used or needed.

Host unit tests (Apple clang or gcc, no Docker; the screen mockups in it need macOS's `sips`):

```bash
scripts/test.sh
```

## Documentation

- [docs/INSTALL.md](docs/INSTALL.md): installing on the Switch, SD card layout, controls (has not been updated for rpynx2)
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md): layers, design decisions, pinned versions, runtime plan (has not been updated for rpynx2)
- [docs/HARDWARE_TESTS.md](docs/HARDWARE_TESTS.md): real-console test checklist (has not been updated for rpynx2)
- [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md): compatibility matrix

## Legal

This repository contains no game assets and no Nintendo SDK material, and it does not
circumvent DRM. Use only games you own in DRM-free form.

The project's own source code is under the MIT License ([LICENSE](LICENSE)).

Third-party code in this repository: cJSON 1.7.18 (MIT, `third_party/cjson/LICENSE`).
LVGL 9.6.0 (MIT) is not stored here: `third_party/lvgl/fetch.sh` downloads it, checksummed.

The built `.nro` files also contain third-party code under its own licenses, which MIT does
not replace:
- `renpy-loader.nro`: libounce (ISC), cJSON (MIT), LVGL (MIT) with its bundled stb_truetype
  (MIT or public domain), TJpgDec (ChaN's free licence) and the Montserrat font (SIL OFL 1.1).
  The text font and button icons are the console's own, read from its shared memory at run
  time; nothing of them is in the `.nro`.
- `renpy-runtime.nro`: CPython (PSF), Ren'Py (MIT, with LGPL-derived parts), the Ren'Py SDK's
  fonts (Source Han Sans Lite and Vazirmatn, SIL OFL 1.1),
  SDL2 (zlib), Mesa (MIT), libounce (ISC) and others.
  - It also statically links devkitPro's switch-ffmpeg, which is **built with `--enable-gpl`**.
  - So the runtime binary as a whole is covered by the **GPL (version 2 or later)**.
  - Anyone who distributes it must provide the complete corresponding source, or a written
    offer for it. Personal use is not affected. Each release of this repository attaches
    FFmpeg's source (`ffmpeg-7.1.tar.xz`, devkitPro's switch-ffmpeg 7.1) next to the runtime;
    the rest is this repository at the release's tag, built in the pinned devkitPro image.
  - To make it LGPL instead, build FFmpeg without `--enable-gpl`. LGPL relinking materials
    would still be needed, because it is linked statically.
