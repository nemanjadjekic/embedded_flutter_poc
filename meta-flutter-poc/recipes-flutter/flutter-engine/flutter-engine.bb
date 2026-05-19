SUMMARY = "Prebuilt Flutter engine for aarch64"
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/BSD-3-Clause;md5=550794465ba0ec5312d6919e796d3bee"

# Flutter engine version - must match the Flutter SDK version used to build the app
FLUTTER_ENGINE_VERSION = "3.19.0"

SRC_URI = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_ENGINE_VERSION}-stable.tar.xz"

S = "${WORKDIR}"

do_install() {
    install -d ${D}${datadir}/flutter/engine
    install -d ${D}${libdir}

    # Install icudtl.dat (required by Flutter runtime)
    if [ -f ${S}/flutter/icudtl.dat ]; then
        install -m 0644 ${S}/flutter/icudtl.dat ${D}${datadir}/flutter/engine/
    fi
}

FILES:${PN} += " \
    ${datadir}/flutter/engine/ \
    ${libdir}/ \
"
