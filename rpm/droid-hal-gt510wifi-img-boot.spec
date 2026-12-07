%define device gt510wifi
%define native_build 1
%define disable_tools 1

%define mkbootimg_cmd sh gt510wifi-mkbootimg.sh %{initrd}

%define root_part_label userdata
%define lvm_root_size 5000

%define display_brightness_path /sys/class/backlight/panel/brightness
%define display_brightness 100

BuildRequires:  python3-base

%include initrd/droid-hal-device-img-boot.inc
