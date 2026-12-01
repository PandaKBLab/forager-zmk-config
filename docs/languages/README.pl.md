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

Jeśli po wgraniu firmware’u Studio nadal pokazuje cztery warstwy, wybierz **Add Layer**, aż będą widoczne wszystkie osiem, a potem zapisz zmiany. Bieżące przypisania klawiszy pozostaną zachowane.

Aby przywrócić fabryczną mapę, wybierz **Restore Stock Settings** w ZMK Studio. Spowoduje to zresetowanie własnych przypisań klawiszy.

## Domyślna mapa klawiszy

### Szybki start

| Co chcesz zrobić | Jak to zrobić |
| --- | --- |
| Przesunąć kursor | Przytrzymaj **Space** prawym kciukiem i użyj klawiszy strzałek na prawej połowie klawiatury. |
| Wpisać cyfry lub symbole | Przytrzymaj **Backspace** lewym kciukiem i użyj odpowiednich klawiszy na warstwie Symbols. |
| Przełączyć urządzenie Bluetooth | Przytrzymaj jednocześnie **Backspace** lewym kciukiem i **Space** prawym, a następnie naciśnij jeden z klawiszy **BT 1–4** w górnym rzędzie lewej połowy. |

Obie wersje domyślnie pokazują wszystkie osiem warstw. Warstwy 0–3 korzystają z pierwotnej mapy Forager, z Colemak-DH jako warstwą bazową.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Środek klawisza pokazuje działanie krótkiego naciśnięcia, a mniejszy napis na dole — przytrzymania. `▽` przekazuje naciśnięcie do następnej aktywnej warstwy poniżej. Niebieskie klawisze należy przytrzymywać.

[Otwórz interaktywną mapę klawiszy](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Zakładki w interaktywnym podglądzie pozwalają otworzyć dowolną z ośmiu warstw.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Domyślna warstwa do zwykłego pisania.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation (nawigacja)

Przytrzymaj **Space** prawym kciukiem.

![Navigation (nawigacja)](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols (symbole)

Przytrzymaj **Backspace** lewym kciukiem.

![Symbols (symbole)](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust (ustawienia)

Przytrzymaj jednocześnie **Backspace** lewym kciukiem i **Space** prawym.

![Adjust (ustawienia)](../keymap/adjust.svg)

GUI to klawisz Windows w systemie Windows lub Command (⌘) w macOS. BT 1–4 to profile Bluetooth. Clear BT usuwa zapisane parowania.

<a name="reserved-layers"></a>

### 4–7 · Warstwy własne

Warstwy 4–7 są domyślnie widoczne. Wszystkie klawisze są przezroczyste (`▽`) i przekazują naciśnięcie do następnej aktywnej warstwy poniżej. Przypisz ich działania w ZMK Studio lub DYA Studio, a następnie ustaw na istniejącej warstwie klawisz, który aktywuje własną warstwę.

<a name="layer-4"></a>

#### 4 · Layer 4

Domyślnie pusta.

<a name="layer-5"></a>

#### 5 · Layer 5

Domyślnie pusta.

<a name="layer-6"></a>

#### 6 · Layer 6

Domyślnie pusta.

<a name="layer-7"></a>

#### 7 · Layer 7

Domyślnie pusta.

## Combos

Domyślna mapa nie zawiera osobnych kombinacji ZMK. Przytrzymaj jednocześnie Backspace lewym kciukiem i spację prawym, aby włączyć warstwę warunkową Adjust.

## Macros

Domyślna mapa nie zawiera makr uruchamianych klawiszem.

## Inne funkcje klawiszy

- **Modyfikatory w rzędzie spoczynkowym.** Krótkie naciśnięcie wpisuje literę. Przytrzymaj klawisz przy naciśnięciu klawisza z przeciwnej połowy, aby użyć modyfikatora widocznego na dole.
- **Smart Shift.** Naciśnij krótko wewnętrzny klawisz kciukowy, aby zastosować Shift do następnego klawisza. Użyj Smart Shift przy aktywnym Shift, aby włączyć Caps Word.
- **Auto Shift.** Krótkie naciśnięcie wpisuje znak główny. Przytrzymanie wpisuje znak widoczny na dole. Znaki interpunkcyjne na diagramach odpowiadają układowi amerykańskiemu.
- **Modyfikatory jednorazowe.** W warstwie Symbols naciśnij Sticky Ctrl, Alt, GUI lub Ctrl+Alt, aby zastosować modyfikator do następnego klawisza.
- Przytrzymaj Shift i naciśnij krótko Backspace, by wysłać Alt + Backspace (Option + Backspace w systemie macOS).

## Kod źródłowy i kompilacja

Mapa domyślna jest oparta na oryginalnym układzie Forager opublikowanym przez carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

Mapa klawiszy i układ fizyczny są w [`boards/shields/forager`](../../boards/shields/forager), a macierz kompilacji w [`build.yaml`](../../build.yaml). Wypchnięcie zmian uruchamia GitHub Actions. Kompilację można również uruchomić ręcznie przez **Run workflow**. Oprogramowanie używa widżetu stanu RGB LED autorstwa [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

W gałęzi Super shield `super_nrf52840_s140_v6` określa dla wszystkich trzech kompilacji obszar aplikacji od `0x26000` włącznie do `0xAD000` bez tego ostatniego adresu. Aby użyć modułu w osobnej konfiguracji ZMK, ustaw rewizję west na `super-nrf52840` i skorzystaj z konfiguracji board, shields i Studio snippet z macierzy kompilacji.
