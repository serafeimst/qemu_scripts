#!/bin/bash

qemu-system-i386 -m 32 -nodefaults -rtc base=localtime -display sdl \
-M pc,accel=kvm,hpet=off,usb=off -cpu host \
-device VGA -device lsi -device sb16 -audio pipewire \
-netdev user,id=net0 -device pcnet,rombar=0,netdev=net0 \
-drive if=floppy,format=raw,file=FD14BOOT.img \
-drive id=freedos,if=none,file=freedos.qcw -device scsi-hd,drive=freedos \
-drive id=dosfiles,if=none,file=fat:rw:/home/serafeim/freedos/files -device scsi-hd,drive=dosfiles \
-cdrom FD14LIVE.iso -boot c \
-full-screen

