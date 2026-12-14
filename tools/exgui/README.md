# SA-MP launcher (exgui)

The SA-MP 0.3.DL server browser, ported from Win32 to Qt. It browses the open.mp master list, keeps favorites, has an RCON console and starts the game.

![Launcher](docs/launcher.png)

## Requirements

* Qt 5.15 or newer, Widgets and Network (tested on 6.11.1)
* Windows or Linux, macOS is untested

Qt is not vendored. Install it from the package manager (`qt6-base-dev`, `qt6-base`, `qt6-qtbase-devel`) or the [Qt installer](https://www.qt.io/download-qt-installer). Without Qt the main build leaves the launcher out.

## Build

It's built with the game as the `samp` target. On its own:

```sh
cmake -S tools/exgui -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

On Windows point CMake at the Qt kit matching the compiler (`-DCMAKE_PREFIX_PATH=C:\Qt\6.11.1\msvc2022_64`). To run it on a machine without Qt, copy Qt's runtime next to it:

```bat
windeployqt --no-translations samp.exe
```

## Running

```sh
samp                                  # the server browser
samp 127.0.0.1:7777 [password]        # connect at once
samp "samp://127.0.0.1:7777"          # ask to connect or add to favorites
```

The game is started with `-c -n <nickname> -h <ip> -p <port>`, plus `-z <password>` and `-w` (*Start windowed* in the settings).

## Platforms

* Settings: `HKEY_CURRENT_USER\Software\SAMP` on Windows, as the original, and `~/.config/SAMP/samp.ini` on Linux.
* Favorites: `GTA San Andreas User Files/SAMP/USERDATA.DAT`, in Documents on Windows and in `$XDG_DATA_HOME` on Linux. The format is the original client's.
* On Linux the native `gta_sa` binary is started from its install folder, no Wine. `SAMP_GTA_EXE` can point at it. The game's output goes to `game-launch.log` next to the favorites.
* The master list goes through Qt Network: direct first, then the system proxy, or the proxy set in the settings. Server queries and RCON are plain UDP and never use a proxy.

## Code

| File | What |
| --- | --- |
| `main.cpp` | command line, single instance |
| `launcher.h` | server, player and rule data |
| `mainwindow.*` | main window, tabs, filter, info panel |
| `servermodel.*` | server list model |
| `query.*` | SA-MP UDP queries |
| `master.*` | open.mp master list |
| `favorites.*` | favorites file |
| `dialogs.*` | about, server properties, settings, import/export |
| `rcon.*` | RCON client and console |
| `pingchart.*` | ping graph |
| `logowidget.*` | SA-MP logo |
| `settings.*` | registry or ini settings |
| `win32style.*` | the original's look |
| `util.*` | paths, icons, host lookup, game start |
