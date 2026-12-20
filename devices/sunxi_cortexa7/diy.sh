#!/bin/bash

shopt -s extglob

SHELL_FOLDER=$(dirname $(readlink -f "$0"))

#bash $SHELL_FOLDER/../common/kernel_6.1.sh

sed -i 's/DEFAULT_PACKAGES +=/DEFAULT_PACKAGES += fdisk lsblk kmod-usb-net-asix-ax88179 kmod-usb-net-rtl8152 kmod-rtl8189es luci-app-diskman automount/' target/linux/sunxi/Makefile

# 2. 为 sunxi 目标添加 Banana Pi M1+ 常用的默认软件包
# 包含：磁盘管理工具、常见 USB 网卡驱动、GPIO 支持、I2C 支持 (用于传感器/RTC)
sed -i 's/DEFAULT_PACKAGES +=/DEFAULT_PACKAGES += fdisk lsblk kmod-usb-net-asix-ax88179 kmod-usb-net-rtl8152 kmod-gpio-button-hotplug kmod-i2c-core kmod-i2c-gpio kmod-rtc-sunxi/' target/linux/sunxi/Makefile

# 3. 强制确保 .config 中包含 Banana Pi M1+ 的设备选型 (防止被上游覆盖)
echo 'CONFIG_TARGET_DEVICE_sunxi_cortexa7_DEVICE_sinovoip_bananapi-m1-plus=y' >> "$SHELL_FOLDER/.config"
echo 'CONFIG_TARGET_DEVICE_sunxi_cortexa7_DEVICE_lemaker_bananapi=y' >> "$SHELL_FOLDER/.config"

# 4. (可选) 针对板载 Broadcom AP6181 WiFi 的固件提示
# 注意：OpenWrt 主线可能不直接包含 AP6181 的闭源固件，
# 建议编译后手动将 brcmfmac43430-sdio.bin 和 .txt 文件放入 /lib/firmware/brcm/ 目录
echo "=========================================================="
echo "提示: Banana Pi M1+ 编译完成，请记得手动补充 AP6181 WiFi 固件"
echo "=========================================================="


