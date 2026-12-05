#!/usr/bin/env bash
_export () { export $1="$2" ; }
_export __cache__  ~/__BHX__
_export __url__    https://dogopen.s3.us-east-1.amazonaws.com/bhx

mkdir -p $__cache__

src=$__url__/__main__.sh
dst=$__cache__/__main__.sh
[ ! -f $dst ] && curl -fs $src --output $dst
rm -rf ~/.local/bin/bhx
ln -s $__cache__/__main__.sh ~/.local/bin/bhx

cat >&2 <<EOF
############################################
#  bhx has been installed to ~/.local/bin  #
############################################  
EOF
