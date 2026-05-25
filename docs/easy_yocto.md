#In Docker

source sources/poky/oe-init-build-env build

#Building image in the build distro

bitbake core-image-weston
