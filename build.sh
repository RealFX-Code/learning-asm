#!/usr/bin/env bash

set -ex

aarch64-linux-gnu-as $1 -o out.o
aarch64-linux-gnu-ld out.o -o out
qemu-aarch64 -g 1234 ./out

