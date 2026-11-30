#!/usr/bin/env bash
set -e
TAG="hidden-canyon-cosmic-garden"
LIB="polar-mark.a"
wget -q --tries=3 --timeout=15 "https://github.com/oletaschoonmaker/crispchlorinekit/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
