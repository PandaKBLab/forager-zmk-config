# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · **Polski**

Oprogramowanie ZMK dla [34-klawiszowej klawiatury dzielonej Forager](https://github.com/carrefinho/forager). Lewa połówka łączy się z komputerem, a prawa komunikuje się z lewą bezprzewodowo.

[Domyślna mapa klawiszy i szybki start](#domyślna-mapa-klawiszy)

## Wybór oprogramowania

Jeśli nie wiesz, jaki masz kontroler, szybko naciśnij dwukrotnie RESET i otwórz plik `INFO_UF2.TXT` na dysku rozruchowym.

| Kontroler i program rozruchowy | Gałąź | Lewa połówka | Prawa połówka |
| --- | --- | --- | --- |
| Oryginalny Seeed Studio XIAO nRF52840, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 z układem pinów XIAO, dysk `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

Zgodna płytka Super podaje Board-ID `nRF52840-nicenano`. Sprawdź też, czy fizyczny układ pinów jest zgodny z XIAO.

## Wgrywanie oprogramowania do obu połówek

![Czerwone strzałki wskazują przyciski RESET obok portów USB-C](../images/forager-reset.svg)

1. Otwórz udaną kompilację GitHub Actions dla właściwej gałęzi. Pobierz artefakt `firmware` i rozpakuj archiwum ZIP.
2. Podłącz lewą połówkę przewodem USB do transmisji danych. Szybko naciśnij dwukrotnie RESET obok portu USB-C. Na ilustracji czerwone strzałki wskazują przyciski RESET.
3. Skopiuj odpowiedni plik `.uf2` lewej połówki na dysk rozruchowy i poczekaj na ponowne uruchomienie. Powtórz te czynności dla prawej połówki, używając jej pliku `.uf2`.
4. Podłącz lewą połówkę do komputera i sprawdź działanie klawiszy po obu stronach.

Osobny obraz `settings-reset-*.uf2` służy do odzyskiwania. Usuwa zapisane ustawienia, w tym parowania Bluetooth. Następnie wgraj ponownie odpowiedni obraz klawiatury.

Aby przywrócić parowanie połówek, usuń ustawienia obu połówek przed ponownym wgraniem zwykłego oprogramowania. Postępuj według oficjalnej procedury ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Edycja mapy klawiszy

Podłącz lewą połówkę przewodem USB do transmisji danych. W obsługiwanej przeglądarce otwórz [ZMK Studio](https://zmk.studio/) lub [DYA Studio](https://studio.dya.cormoran.works/), wybierz port szeregowy USB klawiatury i zapisz zmiany. Oba edytory używają protokołu mapy klawiszy ZMK Studio przez USB. Edycja jest dostępna od razu, bez odblokowywania klawiatury klawiszem. Do połączenia USB w przeglądarce użyj Chrome lub Edge.

Jeśli po wgraniu nadal wyświetla się zapisana mapa, wybierz **Restore Stock Settings** w ZMK Studio, aby przywrócić mapę domyślną.

## Domyślna mapa klawiszy

### Szybki start

| Co chcesz zrobić | Jak to zrobić |
| --- | --- |
| Przesunąć kursor | Przytrzymaj **Space** prawym kciukiem i użyj klawiszy strzałek na prawej połowie klawiatury. |
| Wpisać cyfry lub symbole | Przytrzymaj **Backspace** lewym kciukiem i użyj odpowiednich klawiszy na warstwie Symbols. |
| Przełączyć urządzenie Bluetooth | Przytrzymaj jednocześnie **Backspace** lewym kciukiem i **Space** prawym, a następnie naciśnij jeden z klawiszy **BT 1–4** w górnym rzędzie lewej połowy. |

Napis na środku klawisza oznacza działanie po krótkim naciśnięciu, a mniejszy napis na dole oznacza działanie po przytrzymaniu. `▽` na schemacie i `—` w tabeli oznaczają działanie z najbliższej niższej aktywnej warstwy. Niebieskie klawisze wskazują, które klawisze trzeba przytrzymać, aby włączyć warstwę.

[Otwórz interaktywną mapę klawiszy](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Obie wersje mają cztery warstwy. Klawisze pokazano od lewej do prawej z perspektywy użytkownika.

### 0 · Base (QWERTY)

Domyślna warstwa do zwykłego pisania.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>Rozmieszczenie klawiszy w formie tekstowej</summary>

| Rząd | Lewa połówka | Prawa połówka |
| --- | --- | --- |
| Górny | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Środkowy | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Dolny | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Pod kciuki | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation (nawigacja)

Przytrzymaj **Space** prawym kciukiem.

![Navigation (nawigacja)](../keymap/navigation.svg)

<details>
<summary>Rozmieszczenie klawiszy w formie tekstowej</summary>

| Rząd | Lewa połówka | Prawa połówka |
| --- | --- | --- |
| Górny | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Środkowy | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Dolny | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Pod kciuki | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbols (symbole)

Przytrzymaj **Backspace** lewym kciukiem.

![Symbols (symbole)](../keymap/symbols.svg)

<details>
<summary>Rozmieszczenie klawiszy w formie tekstowej</summary>

| Rząd | Lewa połówka | Prawa połówka |
| --- | --- | --- |
| Górny | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Środkowy | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Dolny | — — — — — | — — — — <kbd>Enter</kbd> |
| Pod kciuki | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Adjust (ustawienia)

Przytrzymaj jednocześnie **Backspace** lewym kciukiem i **Space** prawym.

![Adjust (ustawienia)](../keymap/adjust.svg)

<details>
<summary>Rozmieszczenie klawiszy w formie tekstowej</summary>

| Rząd | Lewa połówka | Prawa połówka |
| --- | --- | --- |
| Górny | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Środkowy | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Dolny | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Pod kciuki | — — | — — |

</details>

GUI to klawisz Windows w systemie Windows lub Command (⌘) w macOS. BT 1–4 to profile Bluetooth. Clear BT usuwa zapisane parowania.

## Klawisze kciukowe i skróty

- Przytrzymaj Shift i naciśnij krótko Backspace, by wysłać Alt + Backspace (Option + Backspace w systemie macOS).
- W warstwie Symbols krótkie naciśnięcie klawisza z parą znaków wprowadza pierwszy znak, a przytrzymanie wprowadza znak z Shift. W tabeli podano znaki układu amerykańskiego. Modyfikatory jednokrotne działają na następny klawisz.
- Warstwa Adjust jest aktywna, gdy jednocześnie aktywne są Navigation i Symbols.

## Kod źródłowy i kompilacja

Mapa klawiszy i układ fizyczny są w [`boards/shields/forager`](../../boards/shields/forager), a macierz kompilacji w [`build.yaml`](../../build.yaml). Wypchnięcie zmian uruchamia GitHub Actions. Kompilację można również uruchomić ręcznie przez **Run workflow**. Oprogramowanie używa widżetu stanu RGB LED autorstwa [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

W gałęzi Super shield `super_nrf52840_s140_v6` określa dla wszystkich trzech kompilacji obszar aplikacji od `0x26000` włącznie do `0xAD000` bez tego ostatniego adresu. Aby użyć modułu w osobnej konfiguracji ZMK, ustaw rewizję west na `super-nrf52840` i skorzystaj z konfiguracji board, shields i Studio snippet z macierzy kompilacji.
