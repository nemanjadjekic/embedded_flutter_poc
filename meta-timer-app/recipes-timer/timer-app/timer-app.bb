SUMMARY = "Flutter Timer Application"
LICENSE = "CLOSED"

inherit flutter-desktop

SRC_URI = ""

S = "${TOPDIR}/../UI/timer_app"

PUBSPEC_APPNAME = "timer_app"

FLUTTER_APPLICATION_PATH = ""

RDEPENDS:${PN} += "\
    flutter-engine \
"
