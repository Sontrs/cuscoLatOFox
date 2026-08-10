#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2024-2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#

#set -o xtrace
FDEVICE="cusco"
# NOTE: THIS_DEVICE=${BASH_ARGV[2]} (garnet's original) doesn't actually work
# as a bash-detection check - BASH_ARGV is only populated when the extdebug
# shell option is set (shopt -s extdebug), which envsetup.sh doesn't set. So
# it reads empty under completely genuine bash too, making the check below
# fire (and exit 1, killing the sourcing shell) regardless of shell. Checking
# $BASH_VERSION instead - that's set unconditionally by real bash, no gating.

fetch_sm84xx_common_repo() {
	local URL=git@gitlab.com:OrangeFox/device/sm84xx-common.git;
	local common=device/motorola/sm84xx-common;

	if [ ! -d $common ]; then
		echo "Cloning $URL ... to $common";
		git clone $URL -b fox_12.1 $common;
	else
		local here=$PWD;
		echo "Device common repository: \"$common\" found. Seeing whether there are updates ...";
		cd $common && git pull;
		cd $here;
	fi
}

fox_get_target_device() {
  if echo "$BASH_SOURCE" | grep -q "/$FDEVICE/"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif set | grep BASH_ARGV | grep -w \"$FDEVICE\"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif echo "${BASH_SOURCE[0]}" | grep -q "/$FDEVICE/"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif echo "$0" | grep -q "$FDEVICE"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	if [ -z "$BASH_VERSION" ]; then
		echo "FDEVICE $FDEVICE , FOX_BUILD_DEVICE $FOX_BUILD_DEVICE , BASH_VERSION $BASH_VERSION ,";
		echo "ERROR! This script requires bash. Run '/bin/bash' and build again.";
		exit 1
	fi

	# sm84xx-common
	fetch_sm84xx_common_repo;
	export FOX_VIRTUAL_AB_DEVICE=1
        export FOX_VANILLA_BUILD=1
    	export FOX_ENABLE_APP_MANAGER=1
	export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
	export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_USE_NANO_EDITOR=1
    	export FOX_DELETE_AROMAFM=1
	export FOX_USE_DATE_BINARY=1
	export FOX_USE_BUSYBOX_BINARY=1

	export FOX_SETTINGS_ROOT_DIRECTORY=/data/recovery
	export FOX_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard

	# KSU, etc.
	# export FOX_ENABLE_KERNELSU_SUPPORT=1
	# export FOX_ENABLE_KERNELSU_NEXT_SUPPORT=1
	# export FOX_ENABLE_SUKISU_SUPPORT=1
else
	if [ -z "$FOX_BUILD_DEVICE" -a -z "$BASH_SOURCE" ]; then
		echo "I: This script requires bash. Not processing the $FDEVICE $(basename $0)"
	fi
fi
#

