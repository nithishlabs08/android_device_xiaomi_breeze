# OrangeFox R12.0 (`fox_12.1`) Source & Build Patches for `breeze`

To reproduce the exact `fox_12.1` recovery build:

1. Clone device & kernel trees into a synced `fox_12.1` tree:
   ```bash
   git clone -b fox_12.1 https://github.com/nithishlabs08/android_device_xiaomi_breeze.git device/xiaomi/breeze
   git clone -b lineage-23.2 https://github.com/nithishlabs08/device_xiaomi_breeze-kernel.git device/xiaomi/breeze-kernel
   ```
2. Apply all patches from the `fox_12.1` root:
   ```bash
   ./apply_patches.sh /path/to/fox_12.1
   ```
3. Build:
   ```bash
   source build/envsetup.sh
   lunch twrp_breeze-eng
   mka recoveryimage
   ```
