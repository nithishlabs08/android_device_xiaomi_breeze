#!/usr/bin/env bash
set -euo pipefail

TOP="${1:-$(pwd)}"
PATCH_DIR="$(cd "$(dirname "$0")/patches" && pwd)"

declare -A MAP=(
  ["build_make.patch"]="build/make"
  ["build_soong.patch"]="build/soong"
  ["bootable_recovery.patch"]="bootable/recovery"
  ["device_qcom_twrp-common.patch"]="device/qcom/twrp-common"
  ["system_core.patch"]="system/core"
  ["system_security.patch"]="system/security"
  ["system_tools_mkbootimg.patch"]="system/tools/mkbootimg"
  ["system_update_engine.patch"]="system/update_engine"
  ["system_vold.patch"]="system/vold"
  ["vendor_twrp.patch"]="vendor/twrp"
)

for patch_file in "${!MAP[@]}"; do
  repo_dir="$TOP/${MAP[$patch_file]}"
  echo "Applying $patch_file -> ${MAP[$patch_file]}"
  git -C "$repo_dir" apply --check "$PATCH_DIR/$patch_file"
  git -C "$repo_dir" apply "$PATCH_DIR/$patch_file"
done
