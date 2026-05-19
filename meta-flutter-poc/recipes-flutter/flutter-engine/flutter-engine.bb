SUMMARY = "Prebuilt Flutter engine for aarch64"
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/BSD-3-Clause;md5=550794465ba0ec5312d6919e796d3bee"

FLUTTER_ENGINE_SHA = "fcf463a2242790d1fdcd9d044f533080f5022e18"

SRC_URI = "https://storage.googleapis.com/flutter_infra_release/flutter/${FLUTTER_ENGINE_SHA}/linux-arm64/linux-arm64-embedder \
           https://storage.googleapis.com/flutter_infra_release/flutter/${FLUTTER_ENGINE_SHA}/linux-arm64/artifacts.zip"

S = "${WORKDIR}"

do_install() {
    install -d ${D}${libdir}
    install -d ${D}${datadir}/flutter/engine

    if [ -f ${S}/libflutter_engine.so ]; then
        install -m 0755 ${S}/libflutter_engine.so ${D}${libdir}/
    fi

    if [ -f ${S}/icudtl.dat ]; then
        install -m 0644 ${S}/icudtl.dat ${D}${datadir}/flutter/engine/
    fi
}

FILES:${PN} += " \
    ${libdir}/libflutter_engine.so \
    ${datadir}/flutter/engine/ \
"
