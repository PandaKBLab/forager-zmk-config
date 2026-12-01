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

If Studio still shows four layers after flashing, select **Add Layer** until all eight are visible, then save. This keeps your current key assignments.

To restore the factory layout instead, select **Restore Stock Settings** in ZMK Studio. This resets your custom key assignments.

## Default keymap

### Quick start

| To do this | Press these keys |
| --- | --- |
| Move the cursor | Hold the right thumb **Space** key and use the arrow keys on the right half. |
| Type numbers or symbols | Hold the left thumb **Backspace** key, then use the Symbols layer. |
| Switch Bluetooth devices | Hold **Backspace + Space** together, then press **BT 1–4** on the left half’s top row. |

Both builds show all eight layers by default. Layers 0–3 use the original Forager defaults, with Colemak-DH as the base layout.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

The center of each key shows the tap action and the smaller text below shows the hold action. `▽` passes through to the next active layer below. Blue highlights show which keys to keep held.

[Explore the interactive keymap](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Use the layer tabs in the interactive viewer to open any of the eight layers.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

This is the layer you type on by default.

![Base (Colemak-DH)](docs/keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation

Hold the right thumb **Space** key.

![Navigation](docs/keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols

Hold the left thumb **Backspace** key.

![Symbols](docs/keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust

Hold the left thumb **Backspace** and right thumb **Space** keys together.

![Adjust](docs/keymap/adjust.svg)

GUI is Windows on Windows or Command (⌘) on macOS. BT 1–4 are Bluetooth profiles. Clear BT removes saved host pairings.

<a name="reserved-layers"></a>

### 4–7 · Custom layers

Layers 4–7 are visible by default. Every key on these layers is transparent (`▽`), so it passes through to the next active layer below. To use a custom layer, assign its keys in ZMK Studio or DYA Studio, then assign a key on a layer you already use to activate it.

<a name="layer-4"></a>

#### 4 · Layer 4

Blank by default.

<a name="layer-5"></a>

#### 5 · Layer 5

Blank by default.

<a name="layer-6"></a>

#### 6 · Layer 6

Blank by default.

<a name="layer-7"></a>

#### 7 · Layer 7

Blank by default.

## Combos

No dedicated combos are assigned in the default keymap. Holding the left thumb Backspace and right thumb Space together activates the Adjust conditional layer.

## Macros

No runtime macros are assigned in the default keymap.

## Other key behaviors

- **Home-row modifiers.** Tap the key to type its letter. Hold it while pressing a key on the opposite half to use the modifier shown below it.
- **Smart Shift.** Tap either inner thumb key to shift the next key. Press Smart Shift while Shift is active to turn on Caps Word.
- **Auto Shift.** Tap a paired key to type the main character. Hold it to type the alternate character shown below. The diagrams use US punctuation.
- **Sticky modifiers.** Tap Sticky Ctrl, Alt, GUI or Ctrl+Alt in Symbols to apply that modifier to the next key.
- Hold Shift and tap Backspace to send Alt + Backspace (Option + Backspace on macOS).

## Source and builds

The default keymap follows the Forager layout published by carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

The keymap and physical layout are in [`boards/shields/forager`](boards/shields/forager). The build matrix is in [`build.yaml`](build.yaml). Push changes to trigger GitHub Actions or start a build manually using **Run workflow**. The firmware uses the RGB LED status widget by [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

On the Super branch, the `super_nrf52840_s140_v6` shield selects the application region from `0x26000` up to, but excluding, `0xAD000` for all three builds. To use the Super module from a separate ZMK config, set the west revision to `super-nrf52840` and reuse its board, shields, and Studio snippet from the build matrix.
