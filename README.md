# PandaKB Forager

**English** · [简体中文](docs/languages/README.zh-CN.md) · [日本語](docs/languages/README.ja.md) · [Deutsch](docs/languages/README.de.md) · [Français](docs/languages/README.fr.md) · [Español](docs/languages/README.es.md) · [Português (Brasil)](docs/languages/README.pt-BR.md) · [한국어](docs/languages/README.ko.md) · [Italiano](docs/languages/README.it.md) · [Русский](docs/languages/README.ru.md) · [Polski](docs/languages/README.pl.md)

ZMK firmware for the [Forager 34-key split keyboard](https://github.com/carrefinho/forager). The left half connects to the computer. The right half communicates wirelessly with the left.

[Default keymap and quick start](#default-keymap)

## Choose your firmware

If you are unsure which controller you have, press its RESET button twice in quick succession and open `INFO_UF2.TXT` on the boot drive.

| Controller and bootloader | Branch | Left half | Right half |
| --- | --- | --- | --- |
| Original Seeed Studio XIAO nRF52840, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 with XIAO pinout, `NICENANO` boot drive, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

On the supported Super board, the Board-ID is `nRF52840-nicenano`. Check that the physical pin layout is XIAO.

## Flash both halves

![Red arrows point to the RESET buttons next to each USB-C port](docs/images/forager-reset.svg)

1. Open a successful GitHub Actions build for your branch. Download the `firmware` artifact and extract the ZIP.
2. Connect the left half via a USB data cable. Quickly press the RESET button next to USB-C twice. The red arrows in the illustration show the RESET buttons.
3. Copy the matching left `.uf2` file onto the boot drive and wait for the keyboard to restart. Repeat with the right half and its matching right `.uf2` file.
4. Connect the left half to the computer and test typing on both halves.

Use the separate `settings-reset-*.uf2` image only for recovery. It clears saved settings, including Bluetooth pairings. Flash the matching keyboard image again afterward.

For split pairing recovery, clear both halves before reflashing the regular firmware. Follow the official ZMK reset procedure. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Edit the keymap

Connect the left half using a USB data cable. Open [ZMK Studio](https://zmk.studio/) or [DYA Studio](https://studio.dya.cormoran.works/) in a compatible browser, select the keyboard’s USB serial port, and save your changes. Both editors use ZMK Studio’s keymap protocol over USB. You can edit immediately without an unlock gesture. Use Chrome or Edge for USB access in your browser.

If your saved layout still appears after flashing, select **Restore Stock Settings** in ZMK Studio to restore the default keymap.

## Default keymap

### Quick start

| To do this | Press these keys |
| --- | --- |
| Move the cursor | Hold the right thumb **Space** key and use the arrow keys on the right half. |
| Type numbers or symbols | Hold the left thumb **Backspace** key, then use the Symbols layer. |
| Switch Bluetooth devices | Hold **Backspace + Space** together, then press **BT 1–4** on the left half’s top row. |

On each key, the center label shows what a tap does and the smaller bottom label shows what a hold does. `▽` on a diagram and `—` in a table both mean the key falls through to the next active layer below. Blue keys show which keys to keep held for that layer.

[Explore the interactive keymap](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Both builds have four layers. Tables show the keys from left to right as viewed while typing.

### 0 · Base (QWERTY)

This is the layer you type on by default.

![Base (QWERTY)](docs/keymap/base.svg)

<details>
<summary>View key positions as text</summary>

| Row | Left half | Right half |
| --- | --- | --- |
| Top | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Home | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Bottom | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Thumbs | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation

Hold the right thumb **Space** key.

![Navigation](docs/keymap/navigation.svg)

<details>
<summary>View key positions as text</summary>

| Row | Left half | Right half |
| --- | --- | --- |
| Top | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Home | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Bottom | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Thumbs | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbols

Hold the left thumb **Backspace** key.

![Symbols](docs/keymap/symbols.svg)

<details>
<summary>View key positions as text</summary>

| Row | Left half | Right half |
| --- | --- | --- |
| Top | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Home | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Bottom | — — — — — | — — — — <kbd>Enter</kbd> |
| Thumbs | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Adjust

Hold the left thumb **Backspace** and right thumb **Space** keys together.

![Adjust](docs/keymap/adjust.svg)

<details>
<summary>View key positions as text</summary>

| Row | Left half | Right half |
| --- | --- | --- |
| Top | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Home | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Bottom | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Thumbs | — — | — — |

</details>

GUI is Windows on Windows or Command (⌘) on macOS. BT 1–4 are Bluetooth profiles. Clear BT removes saved host pairings.

## Thumb actions and shortcuts

- Hold Shift and tap Backspace to send Alt + Backspace (Option + Backspace on macOS).
- On Symbols, tap a paired key for the first character and hold for the shifted character. Symbol pairs are shown for a US keyboard layout. The sticky modifiers apply to the next key.
- Adjust stays active while Navigation and Symbols are both active.

## Source and builds

The keymap and physical layout are in [`boards/shields/forager`](boards/shields/forager). The build matrix is in [`build.yaml`](build.yaml). Push changes to trigger GitHub Actions or start a build manually using **Run workflow**. The firmware uses the RGB LED status widget by [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

On the Super branch, the `super_nrf52840_s140_v6` shield selects the application region from `0x26000` up to, but excluding, `0xAD000` for all three builds. To use the Super module from a separate ZMK config, set the west revision to `super-nrf52840` and reuse its board, shields, and Studio snippet from the build matrix.
