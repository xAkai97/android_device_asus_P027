#!/bin/bash
set -e
export DEVICE=P027
export VENDOR=asus
# This pulls the helper scripts from the main lineage source
export LINEAGE_ROOT=~/android/lineage

if [ -z "$1" ]; then
    SRC=adb
else
    SRC=$1
fi

# Initialize the helper
mkdir -p ../../../vendor/$VENDOR/$DEVICE

# Point this to the CM helper we found
/home/workx/android/lineage/vendor/cm/build/tools/extract_utils.sh "$DEVICE" "$VENDOR" "$LINEAGE_ROOT"
