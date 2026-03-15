#!/bin/bash

VDISK_SIZE=10G
VDISK_FILENAME=warty.qcw
qemu-img create -f qcow2 $VDISK_FILENAME $VDISK_SIZE

#VDISK_SIZE=50G
#VDISK_FILENAME=vdisk.img
#VDISK_FILENAME=freedos.qcw  size 2048M
