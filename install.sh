#!/bin/sh
# Install script for NautyTracesInterface

set -e

help() {
cat <<EOF
Usage: $0 [OPTIONS]

Build NautyTracesInterface

Actions
  -h,  --help                      display this help text and exit

Paths
  --gaproot <path>                 Set GAP root path (default is ../..)
  --nauty <path>                   Path to nauty (default is nauty2_9_3)

Notes
* The kernel extension links nauty.a, which must be position-independent.
  This script configures nauty with --enable-pic, which needs nauty 2.8.8
  or later.

EOF
    exit 0
}

error() {
    printf "\033[31mERROR: %s\033[0m\n" "$*"
    exit 1
}

CURRENT_DIR=${PWD}
NAUTY_PATH=${PWD}/nauty2_9_3
GAPROOT=../..

while [ x"$1" != x ]; do
  option="$1" ; shift
  case "$option" in
    -h | --help ) help ;;

    --gaproot ) GAPROOT="$1"; shift ;;
    --nauty ) NAUTY_PATH="$1"; shift ;;
    -- ) break ;;
    * ) error "unknown option '$option'" ;;
  esac
done

cd $NAUTY_PATH
./configure --enable-pic --disable-shared
# Only nauty.a is linked.
make nauty.a

cd $CURRENT_DIR
./autogen.sh
./configure --with-gaproot=${GAPROOT} --with-nauty=${NAUTY_PATH}
make

exit 0
