#!/bin/bash

qemu-system-i386 \
-hda win2000.qcow2 \
-m 512 \
-boot c \
-vga cirrus \
-device ac97 -audio pipewire \
-rtc base=localtime \
-drive id=external,if=none,snapshot=on,file=fat:ro:external -device ide-hd,drive=external
