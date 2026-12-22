set -e
PKG_DIR=`dirname "$0"`
# Only nauty.a is linked, into a shared kernel extension, so it must be PIC.
cd $PKG_DIR/nauty2_9_3 && ./configure --enable-pic --disable-shared && make nauty.a
