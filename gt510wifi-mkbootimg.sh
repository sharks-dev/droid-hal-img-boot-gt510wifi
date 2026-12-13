#!/bin/sh
set -e
INITRD=$1
OUT=$2
CMDLINE='earlycon console=ttyMSM0,115200'
DTB=msm8916-samsung-gt510.dtb

# Only if your bootloader wants the DTB appended to the kernel (Image.gz on arm64):
#cat /boot/Image.gz /boot/$DTB > Image.gz-dtb

python3 mkbootimg.py --kernel /boot/Image.gz --ramdisk "$INITRD" \
    --base 0x80000000 --kernel_offset 0x00080000 --ramdisk_offset 0x02000000 \
    --second_offset 0x00f00000 --tags_offset 0x01e00000 --pagesize 2048 \
    --header_version 0 --cmdline "$CMDLINE" --output "$OUT"

if [ "$OUT" = hybris-boot.img ]; then
    cp "$INITRD" initrd.img

    cat > extlinux.conf <<EXT
default sailfish

label sailfish
    linux /sailfish/zImage
    fdt /sailfish/$DTB
    initrd /sailfish/initrd.img
    append $CMDLINE
EXT
fi
