#!/bin/sh

git clone git@github.com:matlo/GIMX-firmwares.git
cd GIMX-firmwares
git checkout 48e21bc1268ea4633a2e47343de0396b5b5a8c37

# The Xbox 360 performs a handshake with the controller at boot or whenever the
# controller is plugged in. GIMX is unable to handle the handshake at boot
# which means that the GIMX adapter must be physically unplugged and plugged
# back in every time the Xbox 360 is powered on. For obvious reasons, this is
# not possible when playing remotely. This patch adds a small hack to GIMX to
# enable resetting the adapter remotely. This enables "unplugging and plugging
# back in" the adapter remotely without physically moving anything.

OLD='i\+\+\] = Serial_BlockingReceiveByte.+'
NEW="\n    if(pdata[i] == 'X'){  forceHardReset();  }"
RESULT="$(sed -r "s/($OLD)/\1$NEW/g" EMU360/x360_emu.c)"
printf "%s" "$RESULT" > EMU360/x360_emu.c
