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

Zuvor in Studio gespeicherte Belegungen können nach dem Flashen weiter Vorrang haben. Wähle in ZMK Studio **Restore Stock Settings**, um die neue Standardbelegung zu nutzen. Dadurch werden eigene Tastenzuweisungen gelöscht.

Falls der Mauszeiger nach dem Bluetooth-Update nicht reagiert, entferne Forager aus den Bluetooth-Einstellungen des Computers und kopple die Tastatur erneut.

## Standard-Tastenbelegung

### Schnelleinstieg

| Aktion | So geht’s |
| --- | --- |
| Escape | Tippe die innere linke Daumentaste an. |
| Tab | Drücke auf Base **U + I** gleichzeitig. |
| Vorwärts löschen | Tippe auf Base **X + C + V** gleichzeitig an. |
| Cursor bewegen | Halte **Backspace** und nutze die Pfeiltasten rechts. |
| Zahlen oder Symbole eingeben | Halte **Space** für Numbers + Symbols. |
| Bluetooth-Profil wechseln | Halte auf Base **M + , + .** und drücke rechts in der Grundreihe **J**, **K** oder **L** für Profil **1**, **2** beziehungsweise **3**. |

Beide Builds zeigen acht Ebenen. Die ersten sechs entsprechen der QWERTY-Belegung aus der PandaKB-Forager-Grafik. Ebenen 6 und 7 sind frei belegbar.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Die Mitte einer Taste zeigt die Aktion beim Tippen, der kleinere Text unten die Aktion beim Halten. `▽` reicht den Tastendruck an die nächste aktive Ebene darunter weiter. Blau markiert Tasten, die du gedrückt hältst.

[Interaktive Tastenbelegung ansehen](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Über die Reiter in der interaktiven Ansicht lässt sich jede der acht Ebenen öffnen.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Diese Ebene ist beim Tippen standardmäßig aktiv.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Halte die äußere linke Daumentaste **Backspace**.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Halte die äußere rechte Daumentaste **Space**.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Halte auf Base **M + , + .**. Die Positionen **J**, **K** und **L** rechts wählen die Bluetooth-Profile 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Halte auf Base **X + C + V**. Rechts steuerst du Zeiger, Scrollen, Lautstärke und Medien.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Diese Ebene bietet Bluetooth- und Bootloader-Funktionen. Weise in Studio eine Taste zu, die beim Halten **System** aktiviert.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Eigene Ebenen

Die Ebenen 6 und 7 sind transparent (`▽`). Belege sie in Studio und weise auf einer bestehenden Ebene eine Taste zu, die sie aktiviert.

<a name="layer-6"></a>

#### 6 · Layer 6

Standardmäßig leer.

<a name="layer-7"></a>

#### 7 · Layer 7

Standardmäßig leer.

## Combos

Drücke die angegebenen physischen Tasten gleichzeitig. Die Buchstaben beziehen sich auf die Positionen auf Base.

![Combos](../keymap/combos.svg)

| Ebene | Tasten | Aktion |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Tippen** Delete · **Halten** Media + Mouse |
| Base | M + , + . | **Tippen** GUI + Space · **Halten** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + Space |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Zwei senkrechte Striche einfügen und den Cursor dazwischen setzen |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Alle | X + C | Kopieren (GUI + C) |
| Alle | C + V | Einfügen (GUI + V) |
| Alle | S + D + F | Speichern (GUI + S) |

GUI ist unter macOS Command (⌘) und unter Windows die Windows-Taste. Die Kurzbefehle beschreiben die übliche macOS-Funktion.

## Macros

Die passenden Combos lösen diese Firmware-Makros aus. In DYA Studio bearbeitest du die normalen Tastenzuweisungen. Die Tabellen erklären die integrierten Combos und Makros.

| Ebene | Tasten | Aktion |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Zwei senkrechte Striche einfügen und den Cursor dazwischen setzen |

## Weitere Tastenfunktionen

- **Modifikatoren in der Grundreihe.** Tippe für das Zeichen. Halte die Taste mit einer Taste der anderen Hälfte für den angezeigten Modifikator.
- **Daumentasten.** Die beiden inneren Tasten senden beim Tippen Esc und Enter. Beim Halten senden sie Ctrl + Alt + Shift + GUI beziehungsweise Ctrl + Alt + Shift.
- **Auto Shift.** Halte `/` auf Base für `?` mit dem US-Tastaturlayout.

## Quellcode und Builds

Die Standardbelegung folgt der früheren PandaKB-Forager-Belegung. [Frühere Forager-Belegung](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

Die Tastenbelegung und das physische Layout liegen in [`boards/shields/forager`](../../boards/shields/forager). Die Build-Matrix steht in [`build.yaml`](../../build.yaml). Pushe Änderungen, um GitHub Actions auszulösen, oder starte einen Build manuell über Run workflow. Die Tastatur verwendet die RGB-LED-Statusanzeige von [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Im Super-Branch legt das Shield `super_nrf52840_s140_v6` für alle drei Builds den Anwendungsbereich von `0x26000` bis ausschließlich `0xAD000` fest. Für die Nutzung in einer separaten ZMK-Konfiguration setze die west-Revision auf `super-nrf52840` und übernimm Board, Shields und Studio-Snippet aus der Build-Matrix.
