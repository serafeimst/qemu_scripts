#!/bin/bash

qemu-system-i386 -m 512 -nodefaults -rtc base=localtime -display sdl \
-M pc,accel=kvm,hpet=off,usb=off -cpu host \
-vga cirrus -device lsi -device ac97 -audio pipewire \
-netdev user,id=net0 -device pcnet,rombar=0,netdev=net0 \
-drive id=warty,if=none,file=warty.qcw -device scsi-hd,drive=warty \
-cdrom warty-release-install-i386.iso -boot c \
-full-screen
