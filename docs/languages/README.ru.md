# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · **Русский** · [Polski](README.pl.md)

Прошивка ZMK для [раздельной 34-клавишной клавиатуры Forager](https://github.com/carrefinho/forager). Левая половина подключается к компьютеру, правая соединяется с левой по беспроводной связи.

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

Если после прошивки осталась сохранённая раскладка, выберите **Restore Stock Settings** в ZMK Studio, чтобы восстановить раскладку по умолчанию.

## Раскладка по умолчанию

В обеих сборках четыре слоя. Клавиши показаны слева направо со стороны пользователя. `—` передаёт нажатие следующему активному слою ниже.

### 0 · Base (QWERTY)

| Ряд | Левая половина | Правая половина |
| --- | --- | --- |
| Верхний | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Средний | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Нижний | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Под большие пальцы | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

### 1 · Navigation (навигация)

| Ряд | Левая половина | Правая половина |
| --- | --- | --- |
| Верхний | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Средний | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Нижний | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Под большие пальцы | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

### 2 · Symbols (символы)

| Ряд | Левая половина | Правая половина |
| --- | --- | --- |
| Верхний | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Средний | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Нижний | — — — — — | — — — — <kbd>Enter</kbd> |
| Под большие пальцы | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

### 3 · Adjust (настройки)

| Ряд | Левая половина | Правая половина |
| --- | --- | --- |
| Верхний | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Средний | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Нижний | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Под большие пальцы | — — | — — |

GUI — клавиша Windows в Windows и Command (⌘) в macOS. BT 1–4 — профили Bluetooth. Clear BT удаляет сохранённые сопряжения.

## Клавиши под большие пальцы и сочетания

- Короткое нажатие Backspace под левым большим пальцем отправляет Backspace. Удержание включает Symbols.
- Короткое нажатие Space под правым большим пальцем отправляет пробел. Удержание включает Navigation.
- Удерживайте Backspace и Space вместе, чтобы включить Adjust. Верхний ряд слева выбирает профиль Bluetooth 1–4 или удаляет все сопряжения с компьютерами и другими хостами.
- Удерживайте Shift и коротко нажмите Backspace, чтобы отправить Alt + Backspace (Option + Backspace в macOS).
- На слое Symbols клавиша с парой символов при коротком нажатии вводит первый символ, при удержании — символ с Shift. В таблице показаны символы для американской раскладки. Залипающие модификаторы действуют на следующую клавишу.
- В стандартной раскладке нет позиционных сочетаний ZMK Combo. Слой Adjust включается удержанием двух клавиш слоёв.

## Исходный код и сборка

Раскладка и физическая схема находятся в [`boards/shields/forager`](../../boards/shields/forager), а матрица сборки — в [`build.yaml`](../../build.yaml). Отправка изменений запускает GitHub Actions. Для ручного запуска выберите **Run workflow**. Прошивка использует виджет состояния RGB LED от [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

В ветке Super shield `super_nrf52840_s140_v6` задаёт для всех трёх сборок область приложения от `0x26000` включительно до `0xAD000` исключительно. Для использования модуля в отдельной конфигурации ZMK задайте ревизию west `super-nrf52840` и перенесите плату, shields и Studio snippet из матрицы сборки.
