#!/bin/sh
# Builds the release files in dist/: static Linux and Windows binaries, cross-compiled with zig.
# ZIG=/path/to/zig sh packaging/dist.sh
# With APPIMAGE=dir (holding mksquashfs and runtime-x86_64), also builds an AppImage.
set -eu
cd "$(dirname "$0")/.."
ZIG=${ZIG:-$(command -v zig)}
lib=$(dirname "$ZIG")/lib/libc
v=$(sed -n 's/^#define VERSION "\(.*\)"/\1/p' spectro.c)
name=spectrogramme-secret
flags="-mcpu=x86_64 -O3 -std=c11 -s"
mkdir -p dist/linux/$name-$v dist/win

"$ZIG" cc -target x86_64-linux-musl $flags -o dist/linux/$name-$v/spectro spectro.c
cp LICENSE README.md README.fr.md tests.sh dist/linux/$name-$v/
{ printf 'This program contains the musl C library.\n\n'; cat "$lib/musl/COPYRIGHT"; } > dist/linux/$name-$v/LICENCES-TIERS.txt
tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 -C dist/linux -cf - $name-$v | gzip -9n > dist/$name-$v-linux-x86_64.tar.gz

"$ZIG" cc -target x86_64-windows-gnu $flags -o dist/win/spectro.exe spectro.c -lshell32
cp LICENSE README.md README.fr.md dist/win/
{ printf 'This program contains the mingw-w64 runtime.\n\n'; cat "$lib/mingw/COPYING"; } > dist/win/LICENCES-TIERS.txt
python3 - dist/win dist/$name-$v-windows-x86_64.zip <<'PY'
import os, sys, zipfile
src, out = sys.argv[1:]
with zipfile.ZipFile(out, "w") as z:
    for f in ("spectro.exe", "LICENSE", "README.md", "README.fr.md", "LICENCES-TIERS.txt"):
        i = zipfile.ZipInfo(f, (1980, 1, 1, 0, 0, 0))
        i.compress_type = zipfile.ZIP_DEFLATED
        i.external_attr = 0o644 << 16
        with open(os.path.join(src, f), "rb") as h:
            z.writestr(i, h.read())
PY

if [ -n "${APPIMAGE:-}" ]; then
    app=dist/app
    mkdir -p $app/usr/bin $app/usr/share/licenses/$name
    cp dist/linux/$name-$v/spectro $app/usr/bin/
    cp LICENSE dist/linux/$name-$v/LICENCES-TIERS.txt $app/usr/share/licenses/$name/
    ln -sf usr/bin/spectro $app/AppRun
    printf '[Desktop Entry]\nType=Application\nName=spectro\nExec=spectro\nIcon=spectro\nCategories=Audio;\nTerminal=true\n' > $app/spectro.desktop
    cp packaging/spectro.png $app/spectro.png
    "$APPIMAGE/mksquashfs" $app dist/app.squashfs -root-owned -noappend -all-time 0 -mkfs-time 0 -comp zstd -no-progress > /dev/null
    cat "$APPIMAGE/runtime-x86_64" dist/app.squashfs > dist/$name-$v-x86_64.AppImage
    chmod +x dist/$name-$v-x86_64.AppImage
fi
