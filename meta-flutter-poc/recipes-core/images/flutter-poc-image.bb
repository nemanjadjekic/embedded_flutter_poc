inherit core-image
require recipes-graphics/images/core-image-weston.bb

SUMMARY = "Flutter POC image for Raspberry Pi 4"

IMAGE_INSTALL:append = " \
    flutter-engine \
"
