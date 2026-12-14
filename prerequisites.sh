set -e
PKG_DIR=`dirname "$0"`
# Only nauty.a is linked; some of nauty's tools do not compile as C23.
cd $PKG_DIR/nauty2*r* && ./configure && make nauty.a
