# PandaKB Forager

ZMK firmware for the [Forager 34-key split keyboard](https://github.com/carrefinho/forager). The left half connects to the host and supports [ZMK Studio](https://zmk.studio/) over USB without an unlock gesture. The right half connects wirelessly to the left.

## Choose your firmware

Double-tap RESET on the controller and open `INFO_UF2.TXT` on the boot drive. Both branches use the XIAO nRF52840 pin layout.

| Controller and bootloader | Branch | Keyboard files |
| --- | --- | --- |
| XIAO nRF52840 or compatible board with S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) | `forager-left-xiao.uf2`, `forager-right-xiao.uf2` |
| NoLogo Super nRF52840, XIAO pinout, `NICENANO` boot drive, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) | `forager-left-super-nrf52840.uf2`, `forager-right-super-nrf52840.uf2` |

## Build and flash

1. Open [Build ZMK firmware](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml). Choose a successful run for your branch, or select **Run workflow** and pick the branch. GitHub Actions also builds on push.
2. Download the `firmware` artifact and extract the ZIP. Double-tap RESET on one half, copy its matching UF2 to the boot drive, and wait for it to reboot. Repeat on the other half.
3. Connect the left half over USB to test the keyboard. Use the separate `settings-reset` image only to clear saved settings, including pairings. Reflash the corresponding keyboard image afterward.

## Configuration

The keyboard layout and keymap are in [boards/shields/forager](boards/shields/forager). [build.yaml](build.yaml) selects the firmware for each half. The board uses the [RGB LED widget by caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).
