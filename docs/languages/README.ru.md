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

Если после прошивки осталась сохранённая раскладка, выберите **Restore Stock Settings** в ZMK Studio, чтобы восстановить раскладку по умолчанию.

## Раскладка по умолчанию

### Быстрый старт

| Что нужно сделать | Как сделать |
| --- | --- |
| Переместить курсор | Удерживайте **Space** правым большим пальцем и нажимайте клавиши со стрелками на правой половине. |
| Ввести цифры или символы | Удерживайте **Backspace** левым большим пальцем и нажимайте нужные клавиши на слое Symbols. |
| Переключить Bluetooth-устройство | Одновременно удерживайте **Backspace** левым большим пальцем и **Space** правым, затем нажмите одну из клавиш **BT 1–4** в верхнем ряду левой половины. |

В обеих сборках восемь слоёв. Слои 0–3 повторяют исходную раскладку Forager с базовым слоем Colemak-DH.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4–7](#reserved-layers) · [Combos](#combos) · [Macros](#macros)

В центре клавиши указано действие короткого нажатия, а мелким текстом снизу — действие удержания. `▽` передаёт нажатие на следующий активный слой ниже. Голубым показаны клавиши, которые нужно удерживать.

[Открыть интерактивную раскладку](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
В интерактивном просмотре можно открывать вкладки настроенных слоёв по одной.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Основной слой для обычного набора текста.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation (навигация)

Удерживайте **Space** правым большим пальцем.

![Navigation (навигация)](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols (символы)

Удерживайте **Backspace** левым большим пальцем.

![Symbols (символы)](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust (настройки)

Одновременно удерживайте **Backspace** левым большим пальцем и **Space** правым.

![Adjust (настройки)](../keymap/adjust.svg)

GUI — клавиша Windows в Windows и Command (⌘) в macOS. BT 1–4 — профили Bluetooth. Clear BT удаляет сохранённые сопряжения.

<a name="reserved-layers"></a>

### 4–7 · Резервные слои

Слои 4–7 свободны. Добавьте слой в ZMK Studio или DYA Studio, затем назначьте клавиши и способ его включения.

## Combos

В раскладке по умолчанию нет отдельных комбинаций ZMK. Чтобы включить условный слой Adjust, одновременно удерживайте Backspace левым большим пальцем и Space правым.

## Macros

В раскладке по умолчанию нет исполняемых макросов.

## Другие функции клавиш

- **Модификаторы домашнего ряда.** Короткое нажатие вводит букву. Удерживайте клавишу при нажатии клавиши на противоположной половине, чтобы применить модификатор, указанный внизу.
- **Smart Shift.** Короткое нажатие любой внутренней клавиши под большой палец применяет Shift к следующей клавише. Нажатие Smart Shift при активном Shift включает Caps Word.
- **Auto Shift.** Короткое нажатие вводит основной символ, а удержание вводит символ, показанный внизу. Знаки препинания на схемах соответствуют раскладке США.
- **Одноразовые модификаторы.** На слое Symbols нажмите Sticky Ctrl, Alt, GUI или Ctrl+Alt, чтобы применить модификатор к следующей клавише.
- Удерживайте Shift и коротко нажмите Backspace, чтобы отправить Alt + Backspace (Option + Backspace в macOS).

## Исходный код и сборка

Раскладка по умолчанию основана на оригинальной раскладке Forager, опубликованной carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

Раскладка и физическая схема находятся в [`boards/shields/forager`](../../boards/shields/forager), а матрица сборки — в [`build.yaml`](../../build.yaml). Отправка изменений запускает GitHub Actions. Для ручного запуска выберите **Run workflow**. Прошивка использует виджет состояния RGB LED от [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

В ветке Super shield `super_nrf52840_s140_v6` задаёт для всех трёх сборок область приложения от `0x26000` включительно до `0xAD000` исключительно. Для использования модуля в отдельной конфигурации ZMK задайте ревизию west `super-nrf52840` и перенесите плату, shields и Studio snippet из матрицы сборки.
