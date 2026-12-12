# Qt dependency (not vendored)

The launcher needs only **Qt Core, Gui, Widgets and Network**.  Qt is a large
framework with platform plugins, image/network backends and its own build
system, so its sources are deliberately **not** copied into `third-party/`.

Vendoring the full source would add roughly **971 MB compressed / 1.5 GB zip**
for Qt 6.11.1, require a long Qt build, and make platform-specific updates and
security fixes much harder.  The LGPL/GPL obligations also have to be handled
properly; copying the source does not remove them.

## Tested version

* Qt **6.11.1** (`qtbase` contains the modules used here)
* `qtbase` release tag: `v6.11.1`
* `qtbase` release commit:
  [`59c81a3c2247b821b9b84b4eb8d939b77e07e276`](https://github.com/qt/qtbase/commit/59c81a3c2247b821b9b84b4eb8d939b77e07e276)
* upstream tag page: <https://code.qt.io/cgit/qt/qtbase.git/tag/?h=v6.11.1>
* full source bundle (Qt 6.11.1):
  <https://download.qt.io/official_releases/qt/6.11/6.11.1/single/qt-everywhere-src-6.11.1.tar.xz>
* SHA-256 of that bundle:
  `252acef8c5ae68074d91cadba2ee4a83465051bbb970dd26e8f0daa0f3904e03`

The project also supports Qt **5.15** and newer, but Qt 6.11.1 is the version
used for the current Linux builds.  The CMake build enforces the minimum
version.

## Installing Qt

Use the normal package manager or Qt installer, for example:

* Arch/CachyOS: `qt6-base`
* Debian/Ubuntu: `qt6-base-dev`
* Fedora: `qt6-qtbase-devel`
* Qt Online Installer: <https://www.qt.io/download-qt-installer>
* Qt source build: the bundle above
* vcpkg (`qtbase`) or Conan (`qt`) if the project is integrated into a
  dependency manager

## Reproducible builds

For reproducible CI the Qt **version** should be pinned, not the sources
vendored.  Recommended options, in order:

1. a CI container image or toolchain that provides Qt 6.11.1 (same version as
   tested here);
2. a vcpkg manifest with a `builtin-baseline` commit and the `qtbase` port, or a
   Conan profile/lockfile;
3. install Qt 6.11.1 with the Qt Online Installer and record its path through
   `CMAKE_PREFIX_PATH`.

The release tag, commit and source-bundle checksum above are recorded so a
future build can reproduce the toolchain exactly.
