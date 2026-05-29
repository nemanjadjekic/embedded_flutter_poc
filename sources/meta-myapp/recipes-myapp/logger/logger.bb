SUMMARY = "Simple external logger binary"
LICENSE = "CLOSED"

SRC_URI = "file://mylogger"

S = "${WORKDIR}"

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${WORKDIR}/mylogger ${D}${bindir}/mylogger
}
