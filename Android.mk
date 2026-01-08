LOCAL_PATH := $(call my-dir)

# Ensure this only runs for your specific device
ifeq ($(TARGET_DEVICE),P027)

# Include all subdirectories (like keylayout and configs)
include $(call all-subdir-makefiles)

endif
