# TECNO KJ7 kernel prebuilts (`lineage-24.0-6.12`)

Linux `6.12.121-android16-7-4k` (`android16-6.12` LTS, `KMI_GENERATION=7`) kernel build inputs for
TECNO Spark 20 Pro+ (KJ7 / MT6789).
Check out this repository at `device/tecno/kj7-kernel` in the Android source
tree, alongside `device/tecno/kj7` (`Shinkai-6.12`), using the matching
`lineage-24.0-6.12` branch.

```text
kj7-kernel/
├── COPYING
├── LICENSES/
│   └── Apache-2.0.txt
├── kernel
├── kernel-headers.tar.gz
├── dtb/
│   └── mt6789-kj7.dtb
├── dtbo.img
├── modules.mk
└── modules/
    ├── vendor_ramdisk/
    └── vendor_dlkm/
```

`kernel` is the gzip-compressed `6.12.121-android16-7-4k` kernel payload
built from `RapStuff/android_kernel_tecno_mt6789` (`lineage-24.0-6.12`) with
AOSP Clang 19.0.1 (`r536225`), strictly compliant with the official GKI 6.12
`KMI_GENERATION=7` ABI (`0` CRC mismatches across all 299 shipped modules).
`kernel-headers.tar.gz` contains the matching prebuilt UAPI headers.

`dtb/mt6789-kj7.dtb` is the 6.12 DTB image consumed through
`BOARD_PREBUILT_DTBIMAGE_DIR`.

The root `dtbo.img` is the patched KJ7 6.12 DTBO build payload (including
`richtek,rt1711h` TCPC binding on `i2c6@4e`, stock `mtk_gauge` battery profiles,
and fixed DT table `total_size`) without an OEM AVB footer.

`modules.mk` packages the 6.12.121 modules from `modules/vendor_ramdisk`
(206 modules, including `charger_class`, `sc8950`, `mt6358_battery`,
`mtk_battery_manager`, and signed `zram`/`zsmalloc`) and `modules/vendor_dlkm`
(93 modules), using their `modules.load` / `modules.load.recovery` files.

The KJ7 board and MediaTek 6.12 out-of-tree kernel modules (including
`nt37703a_fhdp_dsi_vdo_dsc_tm_tm_120hz_kj7.ko`,
`rm69220_fhdp_dsi_vdo_dsc_csot_csot_120hz_kj7.ko`, `gt9916_common.ko`,
`focaltech_ft3683g.ko`, `st21nfc.ko`, `flashlights-aw36515.ko`,
`elliptic-ultrasound.ko`, and `vendor/mediatek/kernel_modules/`) are kept at the
root of `RapStuff/device_tecno_kj7-kernel-modules-6.12` (`lineage-24.0-6.12`),
so `RapStuff/android_kernel_tecno_mt6789` (`lineage-24.0-6.12`) stays a pure GKI
6.12 kernel tree.

## Licensing

The prebuilt Linux kernel image, UAPI headers, DTB/DTBO, and kernel modules are
distributed under the GNU General Public License, Version 2 (see
[`COPYING`](COPYING)). Corresponding sources are hosted in
`RapStuff/android_kernel_tecno_mt6789` (`lineage-24.0-6.12`) and
`RapStuff/device_tecno_kj7-kernel-modules-6.12` (`lineage-24.0-6.12`).

Android build definitions (`modules.mk`) are licensed under the Apache License,
Version 2.0 (see [`LICENSES/Apache-2.0.txt`](LICENSES/Apache-2.0.txt)).
