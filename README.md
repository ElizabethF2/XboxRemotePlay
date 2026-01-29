# Xbox Remote Play

This is an old project from around 2013 which enables remotely playing an Xbox 360 from a phone. The Xbox 360 is connected to a PC running Linux via a capture card, a [GIMX](https://gimx.fr) adapter and an IR blaster and the PC acts as a relay between the phone and Xbox. At the time, Xbox 360 emulators could not run commercial games and the Xbox One was not out so this was the only way to play Xbox exclusive games on the go without physically lugging an Xbox everywhere. In modern times, other options like [Xenia](https://xenia.jp), [xemu](https://xemu.app) and Microsoft's [official remote play PWA](https://www.xbox.com/remoteplay) will work better for almost all cases.

## Hardware Setup

  1. Connect the Xbox's video out to a splitter with one end connected to your TV/display and the other connected to the capture card's input.
  2. Connect the capture card to your PC
  3. Buy or build a GIMX adapter and connect one end of it to one of your Xbox's USB ports and the other to your PC
  4. Plug an official wired Xbox 360 controller into your PC
  5. Plug your IR blaster into your PC and position it so it is aligned with your Xbox's IR receiver

## Software Setup

  1. Install VLC, v4l-utils, git, avr-gcc and make
  2. Install a game streaming application to your PC and phone. In 2013, I used Splashtop Streamer as that was the lowest latency remote desktop app I could find. In modern times, [Moonlight](https://moonlight-stream.org)/[Sunshine](https://app.lizardbyte.dev/Sunshine) or Steam's remote play will likely work better.
  3. Download or clone this repo and move the scripts somewhere you can easily access them remotely.
  4. Make the scripts executable via `chmod +x *.sh`
  5. Run `./download_and_patch_gimx.sh`
  6. Build GIMX's firmware using `cd GIMX-firmwares/EMU360 ; make` or use `make help` for help
  7. Install and configure GIMX's PC software and use it to install the patched firmware
  8. Edit `reset_gimx_adapter.sh` and replace `/dev/ttyUSB0` with the path of your GIMX adapter
  9. Edit `view_capture_card.sh` and replace `/dev/video0` with the path of your capture card

## Usage

  1. Remote into your PC from your phone
  2. Run `toggle_xbox_power.sh` to power on the Xbox
  3. Run `view_capture_card.sh` to view the Xbox
  4. Wait for it to finish booting up
  5. Once booted, run `reset_gimx_adapter.sh`
  6. Start GIMX on the PC
  7. You should now be able to control and play the Xbox.
  8. Use the Xbox's UI or `toggle_xbox_power.sh` to power off the Xbox when done.
