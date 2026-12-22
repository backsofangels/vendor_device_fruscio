# Fruscio OS - Vendor Tree

This repository contains the proprietary configuration files, system overlays, and prebuilt applications for **Fruscio OS**. It is designed to be integrated into the AOSP build tree under the `vendor/fruscio/` path.

## Repository Structure

* **`prebuilt/apk/`**: Pre-compiled Android packages included in the system image.
    * `Fruscio/`: The Fruscio e-reader.
    * `KOReader/`: Secondary e-reader, alongside Fruscio.

## Build Integration

To include these components in your build, add the following to your product makefile (e.g., `device/fruscio/fruscio_emu_x86/device.mk`):

```makefile
# Include Vendor Packages
PRODUCT_PACKAGES += \
    Fruscio \
    KOReader

```
