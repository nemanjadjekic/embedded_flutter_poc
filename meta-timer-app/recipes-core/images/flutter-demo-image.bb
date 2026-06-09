SUMMARY = "Flutter Demo Image"

LICENSE = "MIT"

inherit core-image extrausers

IMAGE_INSTALL += " \
    packagegroup-core-boot \
    weston \
    weston-init \
    wayland-utils \
    gtk+3 \
    atk \
    pango \
    cairo \
    harfbuzz \
    gdk-pixbuf \
    libepoxy \
    timer-app \
"

IMAGE_FEATURES += " \
    ssh-server-openssh \
    debug-tweaks \
"

EXTRA_USERS_PARAMS = " \
    usermod -P '' root; \
"

ROOTFS_POSTPROCESS_COMMAND += "create_ld_linux_link;"

create_ld_linux_link() {
    if [ "${MACHINE}" = "qemux86-64" ]; then
        mkdir -p ${IMAGE_ROOTFS}/lib64
        ln -sf /usr/lib/ld-linux-x86-64.so.2 \
            ${IMAGE_ROOTFS}/lib64/ld-linux-x86-64.so.2
    fi
}
