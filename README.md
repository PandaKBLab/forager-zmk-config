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

Saved Studio changes from a previous layout can still take precedence after flashing. In ZMK Studio, select **Restore Stock Settings** to use the new default layout. This clears your custom key assignments.

If the pointer does not respond over Bluetooth after updating, remove Forager from the computer’s Bluetooth device list and pair it again.

## Default keymap

### Quick start

| To do this | Press these keys |
| --- | --- |
| Escape | Tap the left inner thumb key. |
| Tab | Press **U + I** together on Base. |
| Forward Delete | Tap **X + C + V** together on Base. |
| Move the cursor | Hold **Backspace**, then use the arrows on the right half. |
| Type numbers or symbols | Hold **Space**, then use Numbers + Symbols. |
| Switch Bluetooth profiles | Hold **M + , + .** on Base, then press **J**, **K**, or **L** on the right home row for profile **1**, **2**, or **3**. |

Both builds show eight layers. The first six use the QWERTY-based PandaKB Forager layout from the linked diagram. Layers 6 and 7 are writable, blank layers.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

The center of each key shows the tap action and the smaller text below shows the hold action. `▽` passes through to the next active layer below. Blue highlights show which keys to keep held.

[Explore the interactive keymap](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Use the layer tabs in the interactive viewer to open any of the eight layers.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Type on this layer by default.

![Base (QWERTY)](docs/keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Hold the outer left thumb **Backspace** key.

![Arrows + Braces](docs/keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Hold the outer right thumb **Space** key.

![Numbers + Symbols](docs/keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Hold **M + , + .** on Base. The right home-row positions **J**, **K**, and **L** select Bluetooth profiles 1–3.

![Functions + BT](docs/keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Hold **X + C + V** on Base. The right half controls the pointer, scroll, volume, and media.

![Media + Mouse](docs/keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

The System layer contains Bluetooth management, Soft Off, and bootloader controls. To open it, assign a key in Studio that activates **System** while held.

![System](docs/keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Custom layers

All positions on Layers 6 and 7 pass through (`▽`) to the next active layer below. Assign their keys in Studio, then put a layer-switch key on a layer you can already access.

<a name="layer-6"></a>

#### 6 · Layer 6

Blank by default.

<a name="layer-7"></a>

#### 7 · Layer 7

Blank by default.

## Combos

Press the listed physical keys together. Letters identify the key positions on Base, even when another layer is required.

![Combos](docs/keymap/combos.svg)

| Layer | Keys | Action |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Tap** Delete · **Hold** Media + Mouse |
| Base | M + , + . | **Tap** GUI + Space · **Hold** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + Space |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Insert two pipes and move the caret between them |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Any | X + C | Copy (GUI + C) |
| Any | C + V | Paste (GUI + V) |
| Any | S + D + F | Save (GUI + S) |

GUI is Command (⌘) on macOS and the Windows key on Windows. The shortcut names describe the usual macOS actions.

## Macros

These firmware macros run when the matching combos fire. DYA Studio edits ordinary key assignments on this firmware. The macro and combo tables document the built-in shortcuts.

| Layer | Keys | Action |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Insert two pipes and move the caret between them |

## Other key behaviors

- **Home-row modifiers.** Tap to type the character. Hold while pressing a key on the other half to use the modifier shown below.
- **Thumb keys.** The inner left and right thumb keys tap for Esc and Enter. Hold them for Ctrl + Alt + Shift + GUI and Ctrl + Alt + Shift, respectively.
- **Auto Shift.** Hold the Base `/` key for `?` on a US keyboard layout.

## Source and builds

The default keymap follows PandaKB’s earlier Forager layout. [Earlier Forager layout diagram](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

The keymap and physical layout are in [`boards/shields/forager`](boards/shields/forager). The build matrix is in [`build.yaml`](build.yaml). Push changes to trigger GitHub Actions or start a build manually using **Run workflow**. The firmware uses the RGB LED status widget by [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

On the Super branch, the `super_nrf52840_s140_v6` shield selects the application region from `0x26000` up to, but excluding, `0xAD000` for all three builds. To use the Super module from a separate ZMK config, set the west revision to `super-nrf52840` and reuse its board, shields, and Studio snippet from the build matrix.
