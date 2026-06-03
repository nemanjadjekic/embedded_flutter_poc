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
