# Force login getty onto a fixed UART node for RPi4-64.
# With disable-bt enabled, PL011 is typically exposed as ttyAMA0.
SERIAL_CONSOLES:raspberrypi4-64 = "115200;ttyAMA0"
