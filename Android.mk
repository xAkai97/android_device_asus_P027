LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),P027)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
