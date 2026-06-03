SUMMARY = "Timer Flutter Application"
LICENSE = "CLOSED"

inherit systemd

SRC_URI = "file://timer-app.service"

S = "${WORKDIR}"

FLUTTER_BUNDLE_DIR ?= "${TOPDIR}/../UI/timer_app/build/linux/arm64/release/bundle"

SYSTEMD_SERVICE:${PN} = "timer-app.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install() {
    # Install Flutter bundle exactly as built
    install -d ${D}/opt/timer-app

    cp -r ${FLUTTER_BUNDLE_DIR}/* ${D}/opt/timer-app/

    # Install systemd service
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 \
        ${WORKDIR}/timer-app.service \
        ${D}${systemd_system_unitdir}/
}

FILES:${PN} += " \
    /opt/timer-app \
    ${systemd_system_unitdir}/timer-app.service \
"

RDEPENDS:${PN} += " \
    weston \
"

INSANE_SKIP:${PN} += "ldflags file-rdeps"
