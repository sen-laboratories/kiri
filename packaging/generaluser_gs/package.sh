#!/bin/sh
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2026 SEN Labs e.U.
#
# Makes the package `generaluser_gs` for the Kiri repository: the SoundFont GeneralUser GS by S. Christian Collins (https://www.schristiancollins.com/generaluser),
# which the MIDI Kit of Haiku (and SEN Flow) can play with. It is a data package (architecture any): the file goes to data/synth, where Haiku looks for SoundFonts
# (the Midi preferences list it there); the licence goes with it. Run it on Haiku (it needs the `package` command and curl).
#
#   ./package.sh
#
# Environment: OUT_DIR (where the package goes, default ./out), BUILD_DIR (default /tmp/generaluser_gs-build), REVISION (default 1),
# SF2 (a local copy of GeneralUser-GS.sf2 instead of the download; its checksum is verified all the same).
# The files are taken from one commit of https://github.com/mrbumpy409/GeneralUser-GS (the author asks to link to the website or to provide a local copy, not to link the download).
set -e

here=$(cd "$(dirname "$0")" && pwd)
OUT=${OUT_DIR:-$here/out}
BUILD=${BUILD_DIR:-/tmp/generaluser_gs-build}
REVISION=${REVISION:-1}

COMMIT=684543d5e5efaef08d02be50dcda8d552478fa60
VERSION=2.0.3
SHA256=9575028c7a1f589f5770fccc8cff2734566af40cd26ed836944e9a5152688cfe
BASE=https://raw.githubusercontent.com/mrbumpy409/GeneralUser-GS/$COMMIT

STAGE=$BUILD/stage
rm -rf "$STAGE"
mkdir -p "$STAGE/data/synth" "$STAGE/data/licenses" "$STAGE/documentation/packages/generaluser_gs" "$OUT"

fetch() {	# <url> <file>
	curl -fsSL -o "$2" "$1" || { echo "could not download $1" >&2; exit 1; }
}

if [ -n "$SF2" ]; then
	cp "$SF2" "$STAGE/data/synth/GeneralUser-GS.sf2"
else
	fetch "$BASE/GeneralUser-GS.sf2" "$STAGE/data/synth/GeneralUser-GS.sf2"
fi
sum=$(sha256sum "$STAGE/data/synth/GeneralUser-GS.sf2" | cut -d' ' -f1)
[ "$sum" = "$SHA256" ] || { echo "checksum of the SoundFont is $sum, expected $SHA256" >&2; exit 1; }

doc=$STAGE/documentation/packages/generaluser_gs
for file in LICENSE.txt README.md CHANGELOG.md; do
	fetch "$BASE/documentation/$file" "$doc/$file"
done
cp "$doc/LICENSE.txt" "$STAGE/data/licenses/GeneralUser GS License"

pkgversion="$VERSION-$REVISION"
sed -e "s|@VERSION@|$pkgversion|g" "$here/PackageInfo.generaluser_gs.in" > "$STAGE/.PackageInfo"
package create -C "$STAGE" "$OUT/generaluser_gs-$pkgversion-any.hpkg"
echo "created $OUT/generaluser_gs-$pkgversion-any.hpkg"
