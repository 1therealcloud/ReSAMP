# SA-MP launcher (exgui)

Cross-platform Qt rewrite of the SA-MP 0.3.DL server browser that used to be a
Win32-only application. The launcher connects the player to a SA-MP server,
browses the master list, manages favorites and provides an RCON console.

![Launcher screenshot](docs/launcher.png)

The screenshot shows the launcher connected to a local test server.

## Requirements

* CMake 3.16 or newer
* A C++17 compiler
* Qt 6.11.1 (tested) or Qt 5.15+ (Widgets and Network modules)
* Linux and Windows are supported; macOS is untested
* On Linux a native `gta_sa` executable is required (no Wine path)

No third-party sources are vendored. The tested Qt version, upstream commit and
source-bundle checksum are documented in
[`third-party/qt/README.md`](../../third-party/qt/README.md).

## Build

```sh
cmake -S tools/exgui -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

The resulting executable is `build/samp` on Linux (and `samp.exe` on Windows).
The Windows build additionally embeds `resource/samp.ico` and the version
resource from `exgui.rc`.

### Windows

Qt is a build-time dependency and is not vendored, so a Qt development kit has
to be installed on the build machine (not on the machines that only run the
launcher).  The tested version is Qt 6.11.1; Qt 5.15+ also works.

1. Install Visual Studio 2022 with *Desktop development with C++*, CMake, and
   the Qt kit that matches the compiler, for example
   **Qt 6.11.1 MSVC 2022 64-bit**, using the [Qt Online
   Installer](https://www.qt.io/download-qt-installer).  Alternatively use
   vcpkg (`vcpkg install qtbase:x64-windows`) or Conan.
2. Point CMake at the Qt kit (adjust the path to your installation):

   ```bat
   set QT_ROOT=C:\Qt\6.11.1\msvc2022_64
   cmake -S tools/exgui -B build -G "Visual Studio 17 2022" -A x64 ^
         -DCMAKE_PREFIX_PATH=%QT_ROOT%
   cmake --build build --config Release
   ```

   With MinGW use the matching MinGW Qt kit and
   `-G "MinGW Makefiles"`; do not mix the MSVC and MinGW ABIs.
3. `build/Release/samp.exe` is the launcher.  Before distributing it, copy the
   Qt runtime next to it (windeployqt is part of the Qt kit):

   ```bat
   %QT_ROOT%\bin\windeployqt.exe --no-translations build\Release\samp.exe
   ```

   End users then do not need Qt installed.  The same rule applies to the Linux
   build: Qt libraries must be present or bundled by the distribution
   packaging.

## Running

```sh
./build/samp                  # open the server browser
./build/samp 127.0.0.1:7777   # connect immediately
./build/samp "samp://127.0.0.1:7777" [password]
```

`host:port [password]` starts the game directly. A `samp://` URL opens the
dialog that lets the player add the server to favorites or connect right away.

## Platform notes

* **Configuration** — on Windows the launcher keeps using
  `HKEY_CURRENT_USER\Software\SAMP`, so existing settings are preserved. On
  Linux it uses `~/.config/SAMP/samp.ini` (QSettings INI format).
* **Favorites** — on Windows they live in
  `<Documents>/GTA San Andreas User Files/SAMP/USERDATA.DAT`. On Linux they are
  stored in `$XDG_DATA_HOME/GTA San Andreas User Files/SAMP/USERDATA.DAT`
  (usually `/home/<user>/.local/share/GTA San Andreas User Files/SAMP/`), in
  exactly the same binary format as the original client. Favorites found in the
  old Linux Documents location are copied over automatically on first start.
  Files can be exchanged with the Windows build using Import/Export Favorites
  (`*.fav`).
* **Game executable** — chosen in Settings → *San Andreas Installation
  Location*. On Windows `gta_sa.exe` is launched directly from its installation
  directory. On Linux the launcher starts the native `gta_sa` binary (a
  `gta_sa.exe` selection is rejected; Wine is not used). It is started with its
  **installation directory** as the working directory, because this native
  client loads `models/`, `audio/` and `data/` relative to it; starting it from
  the user files folder makes it crash immediately. Launcher data and user
  files still live in `$XDG_DATA_HOME/GTA San Andreas User Files/SAMP/`, i.e.
  `/home/<user>/.local/share/GTA San Andreas User Files/SAMP/` by default.
  `SAMP_GTA_EXE` can point at the executable for auto detection. If no path is
  known, the launcher asks for the installation folder on the first connect.
* **Launch arguments** — `-c -n <nickname> -h <ip> -p <port>`, plus
  `-z <password>` for passworded servers and `-w` when *Start windowed (-w)* is
  enabled in Settings. The windowed option is available on both platforms.
* **Separate game process** — on Linux the game is started with a double fork
  and `setsid`, so it has its own session and keeps running after the launcher
  is closed. On Windows `QProcess::startDetached()` starts it as an independent
  process. Before starting on Linux, the launcher checks that the binary is
  executable and runs `ldd` to report missing libraries. The launcher and the
  game's stdout/stderr are written to `game-launch.log`:
  `$XDG_DATA_HOME/GTA San Andreas User Files/SAMP/game-launch.log` on Linux and
  `<Documents>/GTA San Andreas User Files/SAMP/game-launch.log` on Windows.
  Check this file if the game does not start.
* **Master list / proxy** — downloaded from `https://api.open.mp/servers`
  through Qt Network. The JSON already contains hostname, player counts, game
  mode, language and password flag, so all servers appear immediately; the
  periodic UDP queries then refresh ping and live stats. With *Prefer system
  proxy for master list* unchecked (default) the launcher first tries a direct
  connection through the default OS route (for example a TUN interface) and
  automatically retries through the system proxy if that fails. Checking the
  option tries the system proxy first. An explicit HTTP/SOCKS5 proxy in the
  *Download Proxy* field takes precedence over both. The status of each attempt
  is shown in the progress dialog, and failures list the actual network error.
* **UDP traffic** — server queries and RCON are raw UDP. They never use an
  HTTP/SOCKS proxy and follow the operating system routing table, including TUN
  interfaces created by VPN clients.
* **Single instance** — enforced with `QLockFile`; if the lock directory is not
  writable, the check is skipped instead of blocking startup.

## Code map

| File | Purpose |
| --- | --- |
| `source/main.cpp` | `main()`, command line and single-instance handling |
| `source/mainwindow.*` | main window, toolbar/menus, tabs, filter and info panels |
| `source/servermodel.*` | `QAbstractTableModel` for the server list |
| `source/query.*` | SA-MP UDP query protocol (`i`/`p`/`c`/`r` packets) |
| `source/master.*` | open.mp master list download and JSON parsing |
| `source/favorites.*` | favorites file reader/writer |
| `source/dialogs.*` | About, Server Properties, Settings, import/export dialogs |
| `source/rcon.*` | RCON UDP client and console dialog |
| `source/pingchart.*` | ping history graph |
| `source/logowidget.*` | SA-MP logo bitmap |
| `source/settings.*` | registry (Windows) / INI (Linux) settings |
| `source/util.*` | paths, icons, host resolution, game launching |

## Changes from the Win32 launcher

* All Win32/GDI/common-controls code has been replaced with Qt Widgets;
  `windows.h`, WinSock, WinHTTP, the registry API, and the custom owner-drawn
  controls are gone. The only remaining Windows-specific code is the `.rc` file
  with the application icon and version information, the registry-backed
  settings location, and the direct game launch path. On Linux the launcher
  starts the native `gta_sa` binary and uses the XDG data directory for game
  user files.
* The RCON console is now an in-application window instead of a separate Win32
  console, so it works on Linux too.
* DNS lookups during server queries are asynchronous and cached, so the UI no
  longer blocks on slow resolvers.
* Settings, favorites and the query protocol remain compatible with the
  original SA-MP client.
