# PandaKB Forager

[English](../../README.md) · **简体中文** · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

[Forager 34 键分体键盘](https://github.com/carrefinho/forager)的 ZMK 固件。左半连接电脑，右半通过无线连接左半。

[默认键位与快速上手](#默认键位)

## 选择固件

如果不确定主控型号，快速按两次 RESET，再打开引导盘中的 `INFO_UF2.TXT`。

| 主控与引导程序 | 分支 | 左半固件 | 右半固件 |
| --- | --- | --- | --- |
| 原版 Seeed Studio XIAO nRF52840，S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| XIAO 引脚排列的 NoLogo Super nRF52840，引导盘为 `NICENANO`，S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

对应的 Super 主控 Board-ID 为 `nRF52840-nicenano`，实物引脚也需要是 XIAO 排列。

## 刷写左右两半

![红色箭头指向左右 USB-C 接口旁的 RESET 按钮](../images/forager-reset.svg)

1. 打开对应分支上成功完成的 GitHub Actions 构建，下载 `firmware` 产物并解压 ZIP。
2. 用 USB 数据线连接左半，快速按两次 USB-C 接口旁的 RESET。图中红色箭头指向 RESET 按钮。
3. 将对应的左半 `.uf2` 文件复制到引导盘，等待键盘重启。右半同样操作，复制对应的右半 `.uf2` 文件。
4. 将左半连接电脑，测试左右两半的按键。

独立的 `settings-reset-*.uf2` 用于恢复设置，会清除已保存的设置和蓝牙配对。清除后需重新刷入对应的键盘固件。

恢复分体配对时，请先清除两半设置，再刷回正常固件。参照 ZMK 官方重置流程。 [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## 在线改键

用 USB 数据线连接左半。在支持的浏览器中打开 [ZMK Studio](https://zmk.studio/) 或 [DYA Studio](https://studio.dya.cormoran.works/)，选择键盘的 USB 串口，修改后保存。两者通过 USB 使用 ZMK Studio 的键位协议，连接后可直接改键，无需按键解锁。 浏览器改键请使用 Chrome 或 Edge，以便访问 USB 串口。

如果刷写后仍显示以前保存的键位，可在 ZMK Studio 中选择 **Restore Stock Settings** 恢复默认键位。

## 默认键位

### 快速上手

| 想做什么 | 怎么按 |
| --- | --- |
| 使用方向键 | 按住右拇指的 **空格（Space）**，再按右半的方向键。 |
| 输入数字或符号 | 按住左拇指的 **退格（Backspace）**，再按 Symbols 层的对应按键。 |
| 切换蓝牙设备 | 同时按住 **退格 + 空格**，再按左半上排的 **BT 1–4**。 |

图中，键中央显示轻按功能，底部的小字显示长按功能。图中的 `▽` 和文字表中的 `—` 都表示沿用下面最近一个仍处于激活状态的层。浅蓝色标出进入该层时需要按住的键。

[交互查看键位](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

两个分支均有四层。键位按打字视角从左到右排列。

### 0 · Base（QWERTY 基础层）

日常打字使用的默认层。

![Base（QWERTY 基础层）](../keymap/base.svg)

<details>
<summary>查看文字键位表</summary>

| 行 | 左半 | 右半 |
| --- | --- | --- |
| 上排 | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| 中排 | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| 下排 | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| 拇指键 | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation（导航层）

按住右拇指的 **空格（Space）**。

![Navigation（导航层）](../keymap/navigation.svg)

<details>
<summary>查看文字键位表</summary>

| 行 | 左半 | 右半 |
| --- | --- | --- |
| 上排 | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| 中排 | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| 下排 | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| 拇指键 | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbols（符号层）

按住左拇指的 **退格（Backspace）**。

![Symbols（符号层）](../keymap/symbols.svg)

<details>
<summary>查看文字键位表</summary>

| 行 | 左半 | 右半 |
| --- | --- | --- |
| 上排 | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| 中排 | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| 下排 | — — — — — | — — — — <kbd>Enter</kbd> |
| 拇指键 | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Adjust（设置层）

同时按住左拇指的 **退格（Backspace）** 和右拇指的 **空格（Space）**。

![Adjust（设置层）](../keymap/adjust.svg)

<details>
<summary>查看文字键位表</summary>

| 行 | 左半 | 右半 |
| --- | --- | --- |
| 上排 | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| 中排 | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| 下排 | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| 拇指键 | — — | — — |

</details>

GUI 在 Windows 上是 Windows 键，在 macOS 上是 Command（⌘）键。BT 1–4 是蓝牙配置，Clear BT 清除已保存的主机配对。

## 拇指键与快捷操作

- 按住 Shift 再轻按退格，发送 Alt + Backspace（macOS 上为 Option + Backspace）。
- 在符号层，带两个字符的按键轻按输出第一个字符，按住输出加 Shift 后的字符。表中的字符按美式键盘布局显示。黏滞修饰键作用于下一键。
- Adjust 是条件层。Navigation 和 Symbols 同时启用时，Adjust 生效。

## 源码与构建

键位和物理布局位于 [`boards/shields/forager`](../../boards/shields/forager)，构建矩阵位于 [`build.yaml`](../../build.yaml)。将改动推送到 GitHub 可自动触发 Actions，也可选择 **Run workflow** 手动构建。固件使用 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) 的 RGB LED 状态指示组件。

Super 分支的三个构建都使用 `super_nrf52840_s140_v6` shield，应用分区从 `0x26000` 到 `0xAD000`（不含末址）。在独立的 ZMK 配置中引用该模块时，将 west revision 设为 `super-nrf52840`，并从构建矩阵沿用 board、shield 和 Studio snippet。
