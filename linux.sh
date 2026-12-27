#!/bin/bash

qemu-system-x86_64 \
     -enable-kvm \
     -smp 4 \
     -cpu host \
     -m 8G \
     -drive file=gentoo.img  \
     -boot order=c,menu=on \
     -bios /usr/share/qemu/OVMF.fd \
     -net nic,netdev=net0         \
     -netdev user,id=net0         \
     -device ac97                 \
     -vga std                     \
