#!/bin/bash

qemu-system-i386 \
-cpu pentium \
-hda winnt4.qcow2 \
-m 32 \
-boot c \
-vga cirrus \
-device ac97 -audio pipewire \
-rtc base=localtime \
-drive id=external,if=none,snapshot=on,file=fat:ro:external -device ide-hd,drive=external
