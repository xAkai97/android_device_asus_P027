#!/bin/bash
set -e
export DEVICE=P027
export VENDOR=asus
# This pulls the helper scripts from the main lineage source
export LINEAGE_ROOT=../../..

if [ -z "$1" ]; then
    SRC=adb
else
    SRC=$1
fi

# Initialize the helper
mkdir -p ../../../vendor/$VENDOR/$DEVICE

# This finds the script 3 folders up from here, regardless of your username
HELPER="/home/workx/android/lineage/vendor/cm/build/tools/extract_utils.sh"

# Load the helper functions
. "${HELPER}"

# 1. Prepare the vendor directory
setup_vendor "${DEVICE}" "${VENDOR}" "${LINEAGE_ROOT}"

# 2. Extract the files from the source (dump or adb)
extract "../../../device/${VENDOR}/${DEVICE}/proprietary-files.txt" "${SRC}"
