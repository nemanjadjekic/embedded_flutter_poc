SUMMARY = "Flutter Demo Image"

LICENSE = "MIT"

inherit core-image extrausers

# weston.service is installed with WantedBy=graphical.target, so make
# graphical target the default boot target for compositor autostart.
SYSTEMD_DEFAULT_TARGET = "graphical.target"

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
