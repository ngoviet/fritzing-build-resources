# Fritzing build resources

<!-- readme-axi type=ops -->

**English** · [Tiếng Việt](README.vi.md)

The source of the [Fritzing](https://fritzing.org) app (1.0.6, branch `develop`) plus what it takes to build it on
Windows 11: batch scripts that build, deploy and package a portable Fritzing with Visual Studio 2022 and Qt 6.5,
a step-by-step build guide in Vietnamese, and a one-line fix so qmake finds Boost 1.89.

## Requirements

- Windows 11 or Windows 10, 64-bit, at least 8 GB of RAM (16 GB recommended) and 20 GB of free disk space.
- Visual Studio 2022 Build Tools (C++), Qt 6.5.3 to 6.5.10 (`msvc2019_64` or `msvc2022_64`), CMake and Git on `PATH`.
- These dependencies, built at the paths the scripts expect:

| Dependency | Path |
|---|---|
| Boost 1.89.0 | `D:\fritzing\boost_1_89_0` |
| libgit2 | `D:\fritzing\libgit2\build64\Release` |
| QuaZIP | `D:\fritzing\quazip-6.5.3-1.4intuisphere` |
| Clipper1 6.4.2, built with `/MD` | `D:\fritzing\Clipper1-6.4.2` |
| ngspice (stub header) | `D:\fritzing\ngspice-42` |
| svgpp 1.3.1 | `D:\fritzing\svgpp-1.3.1` |
| fritzing-parts | `D:\fritzing\fritzing-parts` |

How to get and build each one: [HUONG_DAN_BUILD_FRITZING.md](HUONG_DAN_BUILD_FRITZING.md) (Vietnamese). For Linux and
macOS, follow the upstream [developer instructions](https://github.com/fritzing/fritzing-app/wiki).

## Usage

Run the scripts from the source folder (`D:\fritzing\fritzing-app` in the guides). They set up the Visual Studio
environment and find Qt themselves.

```cmd
cd D:\fritzing\fritzing-app
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

The result is `D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip`, a portable Fritzing with the parts library.

| Script | What it does | Output |
|---|---|---|
| `rebuild_fritzing_clipper.bat` | Sets up Visual Studio, finds Qt (6.5.3 to 6.5.10, msvc2022 or msvc2019), cleans the old build, runs qmake with the Clipper1 path and builds Release with nmake | `D:\fritzing\release64\Fritzing.exe` |
| `deploy_fritzing.bat` | Copies the exe, runs windeployqt for the Qt DLLs and plugins, adds git2, quazip, zlib and Qt6Core5Compat, then the translations, sketches, help and resources | `D:\fritzing\release64\deploy\` |
| `rebuild_package_complete.bat` | Builds the package from `deploy`, fritzing-parts and `resources\bins`, checks the components and zips it | `Fritzing-1.0.6-Windows-x64.zip` |
| `rebuild_clipper_md.bat` | Rebuilds Clipper1 with the `/MD` runtime | `D:\fritzing\Clipper1-6.4.2\lib\polyclipping.lib` |
| `test_fritzing.bat` | Checks the key DLLs, copies missing ones and starts Fritzing | — |
| `fix_deploy_dlls.bat` | Copies DLLs still missing after a deploy | — |
| `fix_package_parts.bat` | Adds or refreshes fritzing-parts in the package | — |

After new code lands, run `git pull` here and in `fritzing-parts`, then the three main scripts again. Each script
in detail: [SCRIPTS_REFERENCE.md](SCRIPTS_REFERENCE.md); the short version: [README_BUILD_QUICK.md](README_BUILD_QUICK.md)
(both Vietnamese).

## Troubleshooting

| Error | Fix |
|---|---|
| `qmake not found` | Add Qt to `PATH` (`set PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%`) or set `QTDIR` |
| `cl not found` | Open the Visual Studio Developer Command Prompt, or call `vcvarsall.bat x64` from the Build Tools |
| `cmake not found` | Add CMake to `PATH`, or open a new Command Prompt after installing it |
| `LNK2038` / `LNK2005` runtime library mismatch | Clipper was built with `/MT` while Fritzing uses `/MD`: run `rebuild_clipper_md.bat` |
| `Qt6XXX.dll not found` on start | Run `deploy_fritzing.bat` again, then `fix_deploy_dlls.bat`; `release64\deploy\` must hold every Qt DLL |
| `quazip1-qt6.dll not found` | Copy it from `D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\` into `release64\deploy\` |
| `Unable to find parts git repository` | Run `fix_package_parts.bat`, or copy `fritzing-parts` into the package and drop its `.git` folder |
| `Cannot read file /bins/core.fzb` | Make sure `resources\bins` is in the package; Fritzing can also create `core.fzb` itself |

## Project layout

Added in this repository:

| Path | Content |
|---|---|
| `HUONG_DAN_BUILD_FRITZING.md` | Full Windows 11 build guide: dependencies, build, deploy, package, errors |
| `README_BUILD_QUICK.md` | Quick build, dependency checklist, common errors |
| `SCRIPTS_REFERENCE.md` | What each script does, when to run it, recommended order |
| `*.bat` | The build, deploy, package, test and fix scripts above |
| `pri/boostdetect.pri` | Looks for Boost 1.89 before 1.85 |

From Fritzing:

- **help**: end-user documentation shipped with the app.
- **parts**: not in this repository. Part definitions (`.fzp`) and graphics (`.svg`) live in
  [fritzing-parts](https://github.com/fritzing/fritzing-parts).
- **pri**: submodule definitions for Qt.
- **resources**: binaries and definitions users are not meant to touch, such as fonts, images and special parts.
- **sketches**: example circuits shipped with the app.
- **src**: application logic.
- **tools**: utilities for making releases, converting parts and more.
- **translations**: language translations.

## About Fritzing

Fritzing is Electronic Design Automation software with a low entry barrier, suited to makers and hobbyists. It
offers a real-life "breadboard" view and a parts library with many common high-level components, makes it easy to
communicate about circuits and to turn them into PCB layouts ready for production. It is popular with Arduino and
Raspberry Pi users and widely used in education and creative tinkering.

- Releases for every platform and help to get started: [fritzing.org](https://fritzing.org).
- Problems with Fritzing itself go to the upstream [issue tracker](https://github.com/fritzing/fritzing-app/issues) or
  the [user forum](https://forum.fritzing.org); problems with the Windows scripts here go to this repository.

The Fritzing app was maintained by the Friends-of-Fritzing e.V., a non-profit foundation based in Berlin, Germany. It
grew out of a state-funded research project at the [Interaction Design Lab](http://idl.fh-potsdam.de) at
[Potsdam University of Applied Sciences](http://fh-potsdam.de). The founding team is Prof. Reto Wettach, André
Knörig, Jonathan Cohen and Stefan Hermann, and many [people](http://fritzing.org/about/people/) have contributed
over the years. Since 2019 the project is maintained by Kjell Morgenstern, with support from Peter Van Epp, André
Knörig and AISLER. Fritzing is built on the [Qt](https://www.qt.io) cross-platform framework.

<!-- support:start -->
## Support the project

<p align="center">
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/banner-v2.svg" width="560" alt="Built and maintained by one person in Việt Nam">
</p>

<p align="center">Free and open source. Your support pays for new device support, faster fixes and every release.</p>

<p align="center">
  <a href="https://buymeacoffee.com/ngoviet"><img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/btn-coffee.svg" height="56" alt="Buy me a coffee"></a>
  &nbsp;
  <a href="https://github.com/sponsors/ngoviet"><img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/btn-sponsors.svg" height="56" alt="GitHub Sponsors"></a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/vietqr-card.svg" width="300" alt="VietQR — MB Bank — NGO DUC VIET — 911051212">
  &nbsp;
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/crypto-card.svg" width="300" alt="Crypto — BNB Smart Chain (BEP20) — 0xcbf0402b232cb24b4d998f09a4884f87b5f74750">
</p>

<p align="center"><b>Crypto wallet, BNB Smart Chain (BEP20) only:</b><br><code>0xcbf0402b232cb24b4d998f09a4884f87b5f74750</code></p>

<p align="center">🇻🇳 VietQR: scan with any Vietnamese banking app, transfer note <code>Ung ho fritzing-build-resources</code>. Thank you for keeping this project alive!</p>
<!-- support:end -->

## License

The build scripts and guides added here: [MIT](LICENSE) © Ngô Đức Việt.

Fritzing keeps its own licenses: the source code is under GNU GPL v3 ([LICENSE.GPL3](LICENSE.GPL3)), the
documentation and part designs under Creative Commons Attribution-ShareAlike 3.0 Unported
([LICENSE.CC-BY-SA](LICENSE.CC-BY-SA)); the other `LICENSE.*` files cover bundled libraries. You may publish your own
variation of Fritzing as long as you credit Fritzing and publish it under the GPL; see the
[Fritzing FAQ](http://fritzing.org/faq/).

Not affiliated with Fritzing or the Friends-of-Fritzing e.V.
