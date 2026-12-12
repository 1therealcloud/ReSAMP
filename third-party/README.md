# Third-party libraries

The launcher in `tools/exgui` contains no vendored third-party sources.  It
depends on the system Qt (Widgets and Network) and the C++ standard library.

Qt is intentionally **not** stored here: the tested version, upstream release
commit, source-bundle link and checksum are documented in
[`qt/README.md`](qt/README.md), together with the recommended ways to pin the
toolchain for reproducible builds.

If a small dependency really has to be vendored later, put its sources in this
directory and add it as a static/library target in the exgui CMake build instead
of relying on a system package.  Large frameworks such as Qt should stay
external and be pinned in the CI/toolchain instead.
