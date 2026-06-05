SUMMARY = "Flutter Timer Application"
LICENSE = "CLOSED"

inherit flutter-desktop systemd

SRC_URI = " \
    file://timer-app.service \
    file://timer-app-launch.sh \
"

TIMER_APP_SRC_DIR = "${TOPDIR}/../UI/timer_app"
S = "${WORKDIR}/source"

PUBSPEC_APPNAME = "timer_app"
PUBSPEC_IGNORE_LOCKFILE = "1"

FLUTTER_APPLICATION_PATH = ""

do_copy_source() {
    if [ ! -d "${TIMER_APP_SRC_DIR}" ]; then
        bbfatal "Timer app source directory not found: ${TIMER_APP_SRC_DIR}"
    fi

    rm -rf ${S}
    install -d ${S}
    cp -a ${TIMER_APP_SRC_DIR}/. ${S}/
}

addtask copy_source before do_archive_pub_cache after do_unpack

RDEPENDS:${PN} += "\
    flutter-engine \
    flutter-auto \
    flutter-wayland-client \
    weston-init \
"

do_install:append() {
    install -d ${D}${bindir}
    install -m 0755 ${WORKDIR}/timer-app-launch.sh ${D}${bindir}/timer-app-launch

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/timer-app.service ${D}${systemd_system_unitdir}/timer-app.service
}

SYSTEMD_SERVICE:${PN} = "timer-app.service"
SYSTEMD_AUTO_ENABLE:${PN} = "enable"

FILES:${PN} += " \
    ${bindir}/timer-app-launch \
    ${systemd_system_unitdir}/timer-app.service \
"
