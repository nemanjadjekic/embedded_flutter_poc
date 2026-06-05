# Enable UART in Raspberry Pi firmware config from this layer.
ENABLE_UART:raspberrypi4-64 = "1"

# Keep the primary UART stable on GPIO14/15.
RPI_EXTRA_CONFIG:append:raspberrypi4-64 = "\ndtoverlay=disable-bt\n"
