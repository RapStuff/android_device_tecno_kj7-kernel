# TECNO KJ7 kernel prebuilts

Kernel build inputs for TECNO Spark 20 Pro+ (KJ7 / MT6789).
Check out this repository at `device/tecno/kj7-kernel` in the Android source
tree, alongside `device/tecno/kj7`, using the matching `lineage-24.0` branch.

```text
kj7-kernel/
├── kernel
├── kernel-headers.tar.gz
├── dtb/
│   └── mt6789-kj7.dtb
├── dtbo.img
├── modules.mk
├── modules/
│   ├── vendor_ramdisk/
│   └── vendor_dlkm/
└── stock/
    ├── README.md
    └── dtbo.img
```

`kernel` is the gzip-compressed kernel payload. `kernel-headers.tar.gz`
contains the prebuilt headers used by the device configuration.

`dtb/mt6789-kj7.dtb` is the DTB image consumed through
`BOARD_PREBUILT_DTBIMAGE_DIR`. It retains the Android DT table containing
the KJ7 FDT. There is one build copy of this image.

The root `dtbo.img` is the existing DTBO build payload without the OEM AVB
footer. Android adds the configured signing metadata when building the
partition image. The full OEM partition image is kept in `stock/dtbo.img`
for reference and is not selected by `BoardConfig.mk`.

`modules.mk` packages the modules from `modules/vendor_ramdisk` and
`modules/vendor_dlkm`, using their `modules.load` files. The ramdisk also
contains `modules.load.recovery`. Modules present in both directories serve
separate load contexts and remain in both locations.

The device tree defines `KJ7_KERNEL_PATH` before including `modules.mk`.
When source-built board modules are enabled by the surrounding Android
build, the existing rules substitute those outputs for their prebuilts.
Their source lives separately at `kernel/tecno/kj7-modules`.

This layout change preserves the kernel, headers, DTB/DTBO payloads, module
binaries and load lists. It does not change the kernel version.
