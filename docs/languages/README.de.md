# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · **Deutsch** · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

ZMK-Firmware für die [Forager-Split-Tastatur mit 34 Tasten](https://github.com/carrefinho/forager). Die linke Hälfte verbindet sich als Zentraleinheit mit dem Computer. Die rechte Hälfte kommuniziert drahtlos mit der linken.

[Standard-Tastenbelegung und Schnelleinstieg](#standard-tastenbelegung)

## Passende Firmware auswählen

Wenn du nicht weißt, welchen Controller du hast, drücke dessen RESET-Taste zweimal kurz hintereinander und öffne `INFO_UF2.TXT` auf dem Boot-Laufwerk.

| Controller und Bootloader | Branch | Linke Hälfte | Rechte Hälfte |
| --- | --- | --- | --- |
| Original Seeed Studio XIAO nRF52840, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 mit XIAO-Pinbelegung, Boot-Laufwerk `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

Die unterstützte Super-Platine meldet die Board-ID `nRF52840-nicenano`. Achte auch auf die physische XIAO-Pinbelegung.

## Beide Hälften flashen

![Rote Pfeile zeigen auf die RESET-Tasten neben den beiden USB-C-Anschlüssen](../images/forager-reset.svg)

1. Öffne den erfolgreichen GitHub-Actions-Build für deinen Branch. Lade das Artefakt `firmware` herunter und entpacke die ZIP-Datei.
2. Verbinde die linke Hälfte per USB-Datenkabel. Drücke zweimal kurz hintereinander die RESET-Taste neben dem USB-C-Anschluss. Die roten Pfeile in der Abbildung zeigen auf die RESET-Tasten.
3. Kopiere die passende `.uf2`-Datei für links auf das Boot-Laufwerk und warte, bis die Tastatur neu startet. Wiederhole den Vorgang für die rechte Hälfte mit ihrer passenden `.uf2`-Datei.
4. Verbinde die linke Hälfte wieder mit dem Computer und überprüfe die Eingabe auf beiden Hälften.

Verwende das separate Firmware-Image `settings-reset-*.uf2` nur zur Wiederherstellung. Es löscht gespeicherte Einstellungen einschließlich Bluetooth-Kopplungen. Flashe anschließend wieder die passende Tastatur-Firmware.

Zur Wiederherstellung der Kopplung zwischen den Hälften lösche zuerst die Einstellungen beider Hälften und spiele dann die normale Firmware wieder auf. Folge der offiziellen ZMK-Anleitung. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Tastenbelegung bearbeiten

Verbinde die linke Hälfte per USB-Datenkabel. Öffne [ZMK Studio](https://zmk.studio/) oder [DYA Studio](https://studio.dya.cormoran.works/) in einem kompatiblen Browser, wähle den seriellen USB-Port der Tastatur und speichere deine Änderungen. Beide Editoren verwenden das Tastenbelegungsprotokoll von ZMK Studio über USB. Du kannst direkt mit der Bearbeitung beginnen, ohne die Tastatur zu entsperren. Verwende Chrome oder Edge für die USB-Verbindung im Browser.

Wenn Studio nach dem Flashen weiterhin vier Ebenen zeigt, wähle **Add Layer**, bis alle acht sichtbar sind, und speichere dann. Deine aktuelle Tastenbelegung bleibt erhalten.

Mit **Restore Stock Settings** in ZMK Studio stellst du die Werksbelegung wieder her. Dadurch werden deine eigenen Tastenzuweisungen zurückgesetzt.

## Standard-Tastenbelegung

### Schnelleinstieg

| Aktion | So geht’s |
| --- | --- |
| Den Cursor bewegen | Die **Leertaste (Space)** unter dem rechten Daumen gedrückt halten und die Pfeiltasten auf der rechten Hälfte verwenden. |
| Zahlen oder Symbole eingeben | Die **Rücktaste (Backspace)** unter dem linken Daumen gedrückt halten und die Symbolebene verwenden. |
| Zwischen Bluetooth-Geräten wechseln | **Rücktaste und Leertaste** gleichzeitig gedrückt halten und dann **BT 1–4** in der obersten Reihe der linken Hälfte drücken. |

Beide Builds zeigen standardmäßig alle acht Ebenen. Ebenen 0–3 folgen der Originalbelegung von Forager mit Colemak-DH als Grundebene.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Die Mitte einer Taste zeigt die Aktion beim Tippen, der kleinere Text unten die Aktion beim Halten. `▽` reicht den Tastendruck an die nächste aktive Ebene darunter weiter. Blau markiert Tasten, die du gedrückt hältst.

[Interaktive Tastenbelegung ansehen](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Über die Reiter in der interaktiven Ansicht lässt sich jede der acht Ebenen öffnen.

<a name="layer-0"></a>

### 0 · Basis (Colemak-DH)

Diese Ebene ist beim Tippen standardmäßig aktiv.

![Basis (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation

Die **Leertaste (Space)** unter dem rechten Daumen gedrückt halten.

![Navigation](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbole

Die **Rücktaste (Backspace)** unter dem linken Daumen gedrückt halten.

![Symbole](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Einstellungen

Die linke **Rücktaste (Backspace)** und die rechte **Leertaste (Space)** gleichzeitig gedrückt halten.

![Einstellungen](../keymap/adjust.svg)

GUI ist unter Windows die Windows-Taste und unter macOS die Befehlstaste (⌘). BT 1–4 sind Bluetooth-Profile. Clear BT löscht gespeicherte Kopplungen.

<a name="reserved-layers"></a>

### 4–7 · Eigene Ebenen

Die Ebenen 4–7 sind standardmäßig sichtbar. Alle Tasten sind transparent (`▽`) und reichen die Eingabe an die nächste aktive Ebene darunter weiter. Belege die Tasten in ZMK Studio oder DYA Studio und weise auf einer bestehenden Ebene eine Taste zum Aktivieren der eigenen Ebene zu.

<a name="layer-4"></a>

#### 4 · Layer 4

Standardmäßig leer.

<a name="layer-5"></a>

#### 5 · Layer 5

Standardmäßig leer.

<a name="layer-6"></a>

#### 6 · Layer 6

Standardmäßig leer.

<a name="layer-7"></a>

#### 7 · Layer 7

Standardmäßig leer.

## Combos

In der Standardbelegung sind keine eigenen ZMK-Combos eingerichtet. Halte mit dem linken Daumen Backspace und mit dem rechten die Leertaste gleichzeitig, um die bedingte Ebene Adjust zu aktivieren.

## Macros

Die Standardbelegung enthält keine Laufzeitmakros.

## Weitere Tastenfunktionen

- **Modifikatortasten in der Grundreihe.** Tippe für den Buchstaben. Halte die Taste beim Drücken einer Taste auf der anderen Hälfte, um den unten angezeigten Modifikator zu verwenden.
- **Smart Shift.** Tippe eine der beiden inneren Daumentasten an, um Shift auf die nächste Taste anzuwenden. Drücke Smart Shift bei aktivem Shift, um Caps Word einzuschalten.
- **Auto Shift.** Tippe für das Hauptzeichen. Halte die Taste für das kleinere Zeichen unten. Die Zeichensetzung in den Diagrammen entspricht der US-Belegung.
- **Einmalige Modifikatoren.** Tippe in Symbols auf Sticky Ctrl, Alt, GUI oder Ctrl+Alt, um den Modifikator auf die nächste Taste anzuwenden.
- Halte die Umschalttaste gedrückt und tippe die Rücktaste an, um Alt + Rücktaste zu senden (Option + Rücktaste unter macOS).

## Quellcode und Builds

Die Standardbelegung folgt der ursprünglichen Forager-Belegung von carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

Die Tastenbelegung und das physische Layout liegen in [`boards/shields/forager`](../../boards/shields/forager). Die Build-Matrix steht in [`build.yaml`](../../build.yaml). Pushe Änderungen, um GitHub Actions auszulösen, oder starte einen Build manuell über Run workflow. Die Tastatur verwendet die RGB-LED-Statusanzeige von [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Im Super-Branch legt das Shield `super_nrf52840_s140_v6` für alle drei Builds den Anwendungsbereich von `0x26000` bis ausschließlich `0xAD000` fest. Für die Nutzung in einer separaten ZMK-Konfiguration setze die west-Revision auf `super-nrf52840` und übernimm Board, Shields und Studio-Snippet aus der Build-Matrix.
