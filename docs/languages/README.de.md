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

Wenn nach dem Flashen weiterhin deine gespeicherte Belegung erscheint, kannst du die Standardbelegung in ZMK Studio mit **Restore Stock Settings** wiederherstellen.

## Standard-Tastenbelegung

### Schnelleinstieg

| Aktion | So geht’s |
| --- | --- |
| Den Cursor bewegen | Die **Leertaste (Space)** unter dem rechten Daumen gedrückt halten und die Pfeiltasten auf der rechten Hälfte verwenden. |
| Zahlen oder Symbole eingeben | Die **Rücktaste (Backspace)** unter dem linken Daumen gedrückt halten und die Symbolebene verwenden. |
| Zwischen Bluetooth-Geräten wechseln | **Rücktaste und Leertaste** gleichzeitig gedrückt halten und dann **BT 1–4** in der obersten Reihe der linken Hälfte drücken. |

Die Beschriftung in der Tastenmitte gilt für kurzes Drücken, die kleine Beschriftung unten für Gedrückthalten. `▽` in der Grafik und `—` in der Tabelle übernehmen die Belegung der nächsten aktiven Ebene darunter. Blaue Tasten zeigen, welche Tasten du für diese Ebene gedrückt hältst.

[Interaktive Tastenbelegung ansehen](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Beide Firmware-Versionen haben vier Ebenen. Die Tabellen zeigen die Tasten aus Sicht der tippenden Person von links nach rechts.

### 0 · Basis (QWERTY)

Diese Ebene ist beim Tippen standardmäßig aktiv.

![Basis (QWERTY)](../keymap/base.svg)

<details>
<summary>Tastenpositionen als Text ansehen</summary>

| Reihe | Linke Hälfte | Rechte Hälfte |
| --- | --- | --- |
| Obere Reihe | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Grundreihe | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Untere Reihe | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Daumen | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation

Die **Leertaste (Space)** unter dem rechten Daumen gedrückt halten.

![Navigation](../keymap/navigation.svg)

<details>
<summary>Tastenpositionen als Text ansehen</summary>

| Reihe | Linke Hälfte | Rechte Hälfte |
| --- | --- | --- |
| Obere Reihe | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Grundreihe | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Untere Reihe | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Daumen | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbole

Die **Rücktaste (Backspace)** unter dem linken Daumen gedrückt halten.

![Symbole](../keymap/symbols.svg)

<details>
<summary>Tastenpositionen als Text ansehen</summary>

| Reihe | Linke Hälfte | Rechte Hälfte |
| --- | --- | --- |
| Obere Reihe | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Grundreihe | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Untere Reihe | — — — — — | — — — — <kbd>Enter</kbd> |
| Daumen | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Einstellungen

Die linke **Rücktaste (Backspace)** und die rechte **Leertaste (Space)** gleichzeitig gedrückt halten.

![Einstellungen](../keymap/adjust.svg)

<details>
<summary>Tastenpositionen als Text ansehen</summary>

| Reihe | Linke Hälfte | Rechte Hälfte |
| --- | --- | --- |
| Obere Reihe | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Grundreihe | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Untere Reihe | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Daumen | — — | — — |

</details>

GUI ist unter Windows die Windows-Taste und unter macOS die Befehlstaste (⌘). BT 1–4 sind Bluetooth-Profile. Clear BT löscht gespeicherte Kopplungen.

## Daumentasten und Tastenkürzel

- Halte die Umschalttaste gedrückt und tippe die Rücktaste an, um Alt + Rücktaste zu senden (Option + Rücktaste unter macOS).
- Tippe in der Symbolebene eine doppelt belegte Taste kurz an, um das erste Zeichen einzugeben. Halte sie für das Zeichen mit Umschalttaste gedrückt. Einrastende Modifikatortasten wirken auf den nächsten Tastendruck. Die Zeichenpaare entsprechen der US-Tastaturbelegung.
- Adjust ist aktiv, solange Navigation und Symbols gleichzeitig aktiv sind.

## Quellcode und Builds

Die Tastenbelegung und das physische Layout liegen in [`boards/shields/forager`](../../boards/shields/forager). Die Build-Matrix steht in [`build.yaml`](../../build.yaml). Pushe Änderungen, um GitHub Actions auszulösen, oder starte einen Build manuell über Run workflow. Die Tastatur verwendet die RGB-LED-Statusanzeige von [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Im Super-Branch legt das Shield `super_nrf52840_s140_v6` für alle drei Builds den Anwendungsbereich von `0x26000` bis ausschließlich `0xAD000` fest. Für die Nutzung in einer separaten ZMK-Konfiguration setze die west-Revision auf `super-nrf52840` und übernimm Board, Shields und Studio-Snippet aus der Build-Matrix.
