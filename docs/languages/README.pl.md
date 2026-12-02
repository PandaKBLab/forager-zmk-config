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

Po wgraniu mogą nadal obowiązywać wcześniej zapisane w Studio przypisania. Aby użyć nowego układu domyślnego, wybierz **Restore Stock Settings** w ZMK Studio. Spowoduje to usunięcie własnych przypisań.

Jeśli po aktualizacji wskaźnik nie działa przez Bluetooth, usuń Foragera z ustawień Bluetooth komputera i sparuj go ponownie.

## Domyślna mapa klawiszy

### Szybki start

| Działanie | Jak nacisnąć |
| --- | --- |
| Esc | Krótko naciśnij wewnętrzny klawisz lewego kciuka. |
| Tab | Naciśnij jednocześnie **U + I** na warstwie Base. |
| Usuń znak z prawej | Krótko naciśnij jednocześnie **X + C + V** na warstwie Base. |
| Przesuń kursor | Przytrzymaj **Backspace** i użyj strzałek po prawej stronie. |
| Wpisz cyfry lub symbole | Przytrzymaj **Space**, aby użyć Numbers + Symbols. |
| Zmień profil Bluetooth | Przytrzymaj **M + , + .** na warstwie Base. Naciśnij **J**, **K** lub **L** w środkowym rzędzie po prawej, aby wybrać profil **1**, **2** lub **3**. |

Obie wersje pokazują osiem warstw. Pierwsze sześć używa układu QWERTY ze schematu PandaKB Forager. Warstwy 6 i 7 są wolne.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Środek klawisza pokazuje działanie krótkiego naciśnięcia, a mniejszy napis na dole — przytrzymania. `▽` przekazuje naciśnięcie do następnej aktywnej warstwy poniżej. Niebieskie klawisze należy przytrzymywać.

[Otwórz interaktywną mapę klawiszy](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Zakładki w interaktywnym podglądzie pozwalają otworzyć dowolną z ośmiu warstw.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Warstwa domyślna do pisania.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Przytrzymaj **Backspace**, zewnętrzny klawisz lewego kciuka.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Przytrzymaj **Space**, zewnętrzny klawisz prawego kciuka.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Przytrzymaj **M + , + .** na warstwie Base. Pozycje **J**, **K** i **L** po prawej wybierają profile Bluetooth 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Przytrzymaj **X + C + V** na warstwie Base. Prawa połowa steruje wskaźnikiem, przewijaniem, głośnością i odtwarzaniem.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Warstwa zawiera funkcje Bluetooth i programu rozruchowego. W Studio przypisz klawisz, który podczas przytrzymania włącza **System**.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Warstwy własne

Klawisze warstw 6 i 7 są przezroczyste (`▽`). Przypisz im działania w Studio i ustaw klawisz dostępu na istniejącej warstwie.

<a name="layer-6"></a>

#### 6 · Layer 6

Domyślnie pusta.

<a name="layer-7"></a>

#### 7 · Layer 7

Domyślnie pusta.

## Combos

Naciśnij jednocześnie wskazane fizyczne klawisze na odpowiedniej warstwie. Litery oznaczają ich położenie na warstwie Base.

![Combos](../keymap/combos.svg)

| Warstwa | Klawisze | Działanie |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Krótko** Delete · **Przytrzymaj** Media + Mouse |
| Base | M + , + . | **Krótko** GUI + Space · **Przytrzymaj** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + spacja |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Wstaw dwie kreski pionowe i przesuń kursor między nie |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Wszystkie | X + C | Kopiuj (GUI + C) |
| Wszystkie | C + V | Wklej (GUI + V) |
| Wszystkie | S + D + F | Zapisz (GUI + S) |

GUI to Command (⌘) na macOS lub klawisz Windows na Windows. Nazwy skrótów odpowiadają typowym działaniom w macOS.

## Macros

Odpowiednie kombinacje uruchamiają wbudowane makra. DYA Studio pozwala zmieniać zwykłe przypisania klawiszy. Tabele opisują wbudowane kombinacje i makra.

| Warstwa | Klawisze | Działanie |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Wstaw dwie kreski pionowe i przesuń kursor między nie |

## Inne funkcje klawiszy

- **Modyfikatory w środkowym rzędzie.** Krótkie naciśnięcie wprowadza znak. Przytrzymaj i użyj klawisza na drugiej połowie, aby włączyć wskazany modyfikator.
- **Klawisze kciuków.** Krótkie naciśnięcie wewnętrznych klawiszy daje Esc i Enter. Przytrzymanie włącza odpowiednio Ctrl + Alt + Shift + GUI i Ctrl + Alt + Shift.
- **Auto Shift.** Przytrzymaj `/` na warstwie Base, aby wpisać `?` w układzie amerykańskim.

## Kod źródłowy i kompilacja

Domyślna mapa odpowiada wcześniejszemu układowi PandaKB Forager. [Wcześniejszy schemat klawiszy Forager](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

Mapa klawiszy i układ fizyczny są w [`boards/shields/forager`](../../boards/shields/forager), a macierz kompilacji w [`build.yaml`](../../build.yaml). Wypchnięcie zmian uruchamia GitHub Actions. Kompilację można również uruchomić ręcznie przez **Run workflow**. Oprogramowanie używa widżetu stanu RGB LED autorstwa [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

W gałęzi Super shield `super_nrf52840_s140_v6` określa dla wszystkich trzech kompilacji obszar aplikacji od `0x26000` włącznie do `0xAD000` bez tego ostatniego adresu. Aby użyć modułu w osobnej konfiguracji ZMK, ustaw rewizję west na `super-nrf52840` i skorzystaj z konfiguracji board, shields i Studio snippet z macierzy kompilacji.
