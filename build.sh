#!/usr/bin/env bash

set -ex

# Clean up core dumps
rm -v qemu_out_*.core || true

filename=$(basename -- "$1")
extension="${filename##*.}"

if [[ "$extension" == "S" ]]; then
    aarch64-linux-gnu-gcc -ggdb3 -static -o out "$1"
elif [[ "$extension" == "s" ]]; then
    aarch64-linux-gnu-as "$1" -o out.o
    aarch64-linux-gnu-ld out.o -o out
else
    echo "Unknown file extension: .$extension"
    exit 1
fi

exec qemu-aarch64 -g 1234 ./out
