#
# BoardConfig.mk - Device configuration for Asus ZenPad Z500M (P027)
#

DEVICE_PATH := device/asus/P027

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a72

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53

# CPU / Platform
TARGET_BOARD_PLATFORM := mt8173
TARGET_BOARD_SUFFIX := _64
TARGET_NO_BOOTLOADER := true

# Kernel Addresses (Derived from your abootimg -i output)
TARGET_KERNEL_SOURCE := kernel/asus/P027
TARGET_KERNEL_CONFIG := z500m_defconfig
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00080000
BOARD_RAMDISK_OFFSET := 0x04000000
BOARD_TAGS_OFFSET := 0x0e000000

# Kernel Command Line
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 buildvariant=user androidboot.selinux=permissive

# Partition Sizes (We will refine these later)
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 16777216

# Assertions
TARGET_OTA_ASSERT_DEVICE := P027,ZenPad,Z500M
USE_OPENGL_RENDERER := true
BOARD_EGL_CFG := $(DEVICE_PATH)/egl.cfg
TARGET_USES_ION := true

# MediaTek Hardware Support
BOARD_HAS_MTK_HARDWARE := true
MTK_HARDWARE := true
TARGET_SPECIFIC_HEADER_PATH := $(DEVICE_PATH)/include

# Graphics / Display
TARGET_SCREEN_DENSITY := 320
BOARD_USES_MTK_MTK_GRAPHICS := true
