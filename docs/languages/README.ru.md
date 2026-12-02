# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · **Русский** · [Polski](README.pl.md)

Прошивка ZMK для [раздельной 34-клавишной клавиатуры Forager](https://github.com/carrefinho/forager). Левая половина подключается к компьютеру, правая соединяется с левой по беспроводной связи.

[Раскладка по умолчанию и быстрый старт](#раскладка-по-умолчанию)

## Выбор прошивки

Если модель контроллера неизвестна, быстро нажмите RESET два раза и откройте `INFO_UF2.TXT` на загрузочном диске.

| Контроллер и загрузчик | Ветка | Левая половина | Правая половина |
| --- | --- | --- | --- |
| Оригинальный Seeed Studio XIAO nRF52840, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 с распиновкой XIAO, диск `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

Поддерживаемая плата Super сообщает Board-ID `nRF52840-nicenano`. Убедитесь также, что физическая распиновка соответствует XIAO.

## Прошивка обеих половин

![Красные стрелки указывают на кнопки RESET рядом с разъёмами USB-C](../images/forager-reset.svg)

1. Откройте успешную сборку GitHub Actions для своей ветки. Скачайте артефакт `firmware` и распакуйте ZIP.
2. Подключите левую половину USB-кабелем с передачей данных. Быстро нажмите RESET рядом с разъёмом USB-C два раза. На схеме кнопки RESET отмечены красными стрелками.
3. Скопируйте на загрузочный диск подходящий левый файл `.uf2` и дождитесь перезапуска. Повторите для правой половины с подходящим правым файлом `.uf2`.
4. Подключите левую половину к компьютеру и проверьте ввод на обеих половинах.

Отдельный образ `settings-reset-*.uf2` используется для восстановления. Он стирает сохранённые настройки, включая сопряжения Bluetooth. Затем заново прошейте соответствующий образ клавиатуры.

Чтобы восстановить сопряжение половин, сбросьте настройки обеих половин перед повторной установкой обычной прошивки. Следуйте официальной инструкции ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Редактирование раскладки

Подключите левую половину USB-кабелем с передачей данных. В совместимом браузере откройте [ZMK Studio](https://zmk.studio/) или [DYA Studio](https://studio.dya.cormoran.works/), выберите последовательный USB-порт клавиатуры и сохраните изменения. Оба редактора используют протокол раскладки ZMK Studio по USB. Разблокировка клавишей для редактирования не требуется. Для подключения по USB в браузере используйте Chrome или Edge.

Если после прошивки Studio по-прежнему показывает четыре слоя, нажимайте **Add Layer**, пока не будут видны все восемь, затем сохраните изменения. Текущие назначения клавиш сохранятся.

После прошивки могут сохраниться прежние назначения, записанные через Studio. Чтобы использовать новую раскладку по умолчанию, выберите **Restore Stock Settings** в ZMK Studio. Это удалит пользовательские назначения.

Если после обновления указатель не работает по Bluetooth, удалите Forager из списка устройств в настройках Bluetooth компьютера и подключите его заново.

## Раскладка по умолчанию

### Быстрый старт

| Действие | Какие клавиши нажать |
| --- | --- |
| Esc | Коротко нажмите внутреннюю клавишу под левым большим пальцем. |
| Tab | На слое Base одновременно нажмите **U + I**. |
| Удаление вперёд | На слое Base одновременно коротко нажмите **X + C + V**. |
| Переместить курсор | Удерживайте **Backspace** и используйте стрелки на правой половине. |
| Ввести числа или символы | Удерживайте **Space** для перехода к Numbers + Symbols. |
| Выбрать профиль Bluetooth | Удерживайте **M + , + .** на слое Base. Нажмите **J**, **K** или **L** справа, чтобы выбрать профиль **1**, **2** или **3**. |

Обе сборки показывают восемь слоёв. Первые шесть соответствуют раскладке QWERTY на схеме PandaKB Forager. Слои 6 и 7 свободны.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

В центре клавиши указано действие короткого нажатия, а мелким текстом снизу — действие удержания. `▽` передаёт нажатие на следующий активный слой ниже. Голубым показаны клавиши, которые нужно удерживать.

[Открыть интерактивную раскладку](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Вкладки интерактивного просмотра позволяют открыть любой из восьми слоёв.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Основной слой для набора текста.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Удерживайте внешнюю клавишу **Backspace** под левым большим пальцем.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Удерживайте внешнюю клавишу **Space** под правым большим пальцем.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

На слое Base удерживайте **M + , + .**. Позиции **J**, **K** и **L** справа выбирают профили Bluetooth 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

На слое Base удерживайте **X + C + V**. Справа доступны указатель, прокрутка, громкость и воспроизведение.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

На этом слое доступны функции Bluetooth и загрузчика. В Studio назначьте клавишу, которая при удержании включает **System**.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Пользовательские слои

Клавиши слоёв 6 и 7 прозрачны (`▽`). Назначьте им действия в Studio и добавьте клавишу перехода на существующем слое.

<a name="layer-6"></a>

#### 6 · Layer 6

По умолчанию пустой.

<a name="layer-7"></a>

#### 7 · Layer 7

По умолчанию пустой.

## Combos

Одновременно нажмите указанные физические клавиши на нужном слое. Буквы обозначают позиции на слое Base.

![Combos](../keymap/combos.svg)

| Слой | Клавиши | Действие |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Коротко** Delete · **Удерживать** Media + Mouse |
| Base | M + , + . | **Коротко** GUI + Space · **Удерживать** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + пробел |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Вставить две вертикальные черты и переместить курсор между ними |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Все | X + C | Копировать (GUI + C) |
| Все | C + V | Вставить (GUI + V) |
| Все | S + D + F | Сохранить (GUI + S) |

GUI — это Command (⌘) в macOS и клавиша Windows в Windows. Названия сочетаний описывают их обычное действие в macOS.

## Macros

Соответствующие комбинации запускают встроенные макросы. В DYA Studio можно менять обычные назначения клавиш. В таблицах приведены встроенные комбинации и макросы.

| Слой | Клавиши | Действие |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Вставить две вертикальные черты и переместить курсор между ними |

## Другие функции клавиш

- **Модификаторы в основном ряду.** Короткое нажатие вводит символ. Удерживайте клавишу при нажатии на другой половине, чтобы использовать указанный модификатор.
- **Клавиши больших пальцев.** Короткое нажатие на внутренние клавиши даёт Esc и Enter. Удержание включает соответственно Ctrl + Alt + Shift + GUI и Ctrl + Alt + Shift.
- **Auto Shift.** Удерживайте `/` на слое Base для ввода `?` в раскладке США.

## Исходный код и сборка

Раскладка по умолчанию соответствует более ранней схеме PandaKB Forager. [Прежняя схема Forager](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

Раскладка и физическая схема находятся в [`boards/shields/forager`](../../boards/shields/forager), а матрица сборки — в [`build.yaml`](../../build.yaml). Отправка изменений запускает GitHub Actions. Для ручного запуска выберите **Run workflow**. Прошивка использует виджет состояния RGB LED от [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

В ветке Super shield `super_nrf52840_s140_v6` задаёт для всех трёх сборок область приложения от `0x26000` включительно до `0xAD000` исключительно. Для использования модуля в отдельной конфигурации ZMK задайте ревизию west `super-nrf52840` и перенесите плату, shields и Studio snippet из матрицы сборки.
