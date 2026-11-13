#!/usr/bin/env bash

gdb -q --nh \
          -ex 'set architecture aarch64' \
          -ex 'file example' \
          -ex 'target remote localhost:1234' \
          -ex 'layout split' \
          -ex 'layout regs'
