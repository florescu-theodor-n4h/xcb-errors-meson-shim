   #!/bin/sh
   set -e
   src="$1"
   bld="$2"
   stage="$3"
   lib_out="$PWD/$4"
   hdr_out="$PWD/$5"

   mkdir -p "$bld"
   cd "$bld"
   "$src/configure" --prefix=/usr --disable-static
   make -j"$(nproc)"
   make install DESTDIR="$stage"

   cp "$stage/usr/lib/libxcb-errors.so.0.0.1" "$lib_out"
   cp "$stage/usr/include/xcb/xcb_errors.h" "$hdr_out"

