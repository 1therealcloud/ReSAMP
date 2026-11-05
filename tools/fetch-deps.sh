#!/usr/bin/env bash
# Downloads the files the build needs into deps/<name>/ (gitignored) and checks them against their sha256s.
# Files already downloaded are checked and not fetched again; interrupted downloads resume.
set -euo pipefail
cd "$(dirname "$0")/.."

# fetch <name> <file> <url> [sha256]
fetch() {
  local dir="deps/$1" file="$2" url="$3" sha="${4:-}"
  mkdir -p "$dir"
  if [ ! -f "$dir/$file" ] || { [ -n "$sha" ] && ! echo "$sha  $dir/$file" | sha256sum -c --status; }; then
    echo "fetching $file"
    curl -fL --retry 5 --retry-all-errors -C - -o "$dir/$file" "$url"
  fi
  [ -z "$sha" ] || echo "$sha  $dir/$file" | sha256sum -c
}

# compact.rar is password protected, tools/extract-deps.sh unpacks it
fetch compact compact.rar https://public.sannybuilder.com/gtasa_exe_idb/compact.rar \
  576afc9d4b25a988490fc671e00def3575c6b358b2113b4e1420fe743c72a3fe
fetch vsnet2002 en_vs.net_pro_full.exe https://archive.org/download/en_vs.net_pro_full/en_vs.net_pro_full.exe \
  440949f3d152ee0375050c2961fc3c94786780b5aae7f6a861a5837e03bf2dac
fetch dx90bsdk dx90bsdk.exe https://archive.org/download/dx90bsdk/dx90bsdk.exe \
  8949747e609c4d8422772ad4334d86199e69411e1fbd2ae043cf8783e8f2c31b
fetch qt6sdk QT6SDK_Win.zip https://ftpmirror.your.org/pub/misc/apple/ftp.apple.com/developer/Development_Kits/QT6SDK_Win.zip \
  b5a921394d642c7b3228ac755ffb63d8497751beed24286af8387aae4fda67ff
fetch rw36 RW36.zip http://aap.papnet.eu/RW/RW36.zip \
  fad9555d05e4aa4e97ca51a0ce077563868b6c837ee1a387a6626e65c85ee64c
