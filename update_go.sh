#!/usr/bin/env bash
set -e
LIB="velvet-crest.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/kirivellejh/nodestockygraph/releases/download/golden-delta-gentle-badger/velvet-crest.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
