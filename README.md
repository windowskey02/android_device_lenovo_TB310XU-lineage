# LineageOS 22.2 Device Tree for Lenovo Tab M9 LTE (TB310XU)

Built from live TB310XU (`S000916_260105_ROW`) root dump + Android 15/MT6768 references.

## Hardware Summary
- **SoC / Platform:** MediaTek Helio G80 / `MT8786V/CT` (`mt6768`, `t6100a_lte`)
- **Kernel:** `4.19.191` (prebuilt stock kernel, header v2, pagesize 2048)
- **Vendor:** Android 12 (`VNDK 31`, `first_api_level = 31`, `board.first_api_level = 30`)
- **System (stock):** Android 13 (`TP1A.220624.014`)
- **Partitions:** Virtual A/B (`super` 8 GiB: `system`, `vendor`, `product` ext4; `boot_a/b` 32M, `vendor_boot_a/b` 64M, `dtbo_a/b` 8M, `vbmeta*` 8M)
- **Touch / Audio / Charging:** `fts_ts`, dual `aw883xx_smartpa`, `sgm37604a`, `ocp2138`, `aw35615` / `sgm41542` / `sc89890h`, `aw9610x_sar`
- **Connectivity:** MT6631 / Connac1x (`wmt_drv`, `wlan_drv_gen4m`, `bt_drv_connac1x`, `gps_drv`, `fmradio_drv_mt6631`)
- **HALs:** `audio@7.0`, `bluetooth@1.1`, `bluetooth.audio@2.1`, `camera.provider@2.6`, `graphics.allocator@4.0`, `graphics.composer@2.1`, `graphics.mapper@4.0`, `keymaster@4.1`, `media.omx@1.0`, `radio@1.6` (single SIM `slot1`)

## Next Steps Before First Build
1. Populate `kernel/lenovo/TB310XU/` with `Image.gz`, `dtb.img`, and `dtbo.img` from stock Lenovo kernel/firmware.
2. Curate `proprietary-files.txt` (2069 raw `/vendor` entries currently listed) and generate `vendor/lenovo/TB310XU/` with `extract-files.py`.
3. Add `sepolicy/vendor/` rules from `refs/transsion_mt6768-common_15` / `refs/xiaomi_mt6768-common` as needed.
4. Push to GitHub and build on GCP Spot `c2d-standard-16` + 500 GB `pd-balanced`:
   ```bash
   source build/envsetup.sh
   lunch lineage_TB310XU-userdebug
   mka bacon
   ```
