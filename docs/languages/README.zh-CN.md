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

如果刷写后 Studio 仍只显示 4 层，可使用 **Add Layer（添加层）**，直到可见层数达到 8 层，然后保存。这样可保留现有键位。

刷写后仍可能沿用旧版在 Studio 中保存的改键。要使用新版默认键位，在 ZMK Studio 选择 **Restore Stock Settings**。这会清除自定义键位。

如果更新后蓝牙模式下鼠标指针没有反应，请在电脑的蓝牙列表中移除 Forager，再重新配对。

## 默认键位

### 快速上手

| 想做什么 | 怎么按 |
| --- | --- |
| Escape（Esc） | 轻按左手内侧拇指键。 |
| Tab | 在基础层同时按 **U + I**。 |
| 向前删除（Delete） | 在基础层同时轻按 **X + C + V**。 |
| 移动光标 | 按住 **退格**，再按右半的方向键。 |
| 输入数字或符号 | 按住 **空格**，使用 Numbers + Symbols 层。 |
| 切换蓝牙配置 | 在基础层同时按住 **M + 逗号 + 句号**，再按右半主行的 **J**、**K** 或 **L**，选择蓝牙配置 **1**、**2** 或 **3**。 |

两版固件默认显示八层。前六层采用链接图中 PandaKB Forager 的 QWERTY 系列布局，第 6 和第 7 层是空白可改层。

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

键帽中央显示轻按功能，底部的小字显示长按功能。`▽` 表示沿用下方最近的激活层。浅蓝色标出需要持续按住的键。

[交互查看键位](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
在交互查看器中，可通过标签打开八层中的任意一层。

<a name="layer-0"></a>

### 0 · Base (QWERTY)

这是日常打字使用的基础层。

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

按住左手外侧拇指键 **退格**。

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

按住右手外侧拇指键 **空格**。

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

在基础层同时按住 **M + 逗号 + 句号**。右半主行 **J、K、L** 的位置分别选择蓝牙配置 1–3。

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

在基础层同时按住 **X + C + V**。右半提供鼠标移动、滚动、音量和媒体控制。

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

System 层包含蓝牙管理、软关机和引导程序控制。在 Studio 分配一个按住时启用 **System** 的切层键，即可进入。

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · 自定义层

第 6 和第 7 层均为透传（`▽`），会沿用下方激活层的键位。在 Studio 分配按键后，再在已有层分配一个切层键。

<a name="layer-6"></a>

#### 6 · Layer 6

默认空白。

<a name="layer-7"></a>

#### 7 · Layer 7

默认空白。

## Combos

在指定层同时按表中的物理按键。字母始终指基础层上的键帽位置。

![Combos](../keymap/combos.svg)

| 适用层 | 按键 | 功能 |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **轻按** Delete · **按住** Media + Mouse |
| Base | M + , + . | **轻按** GUI + Space · **按住** Functions + BT |
| Base | W + E + R | Caps Word（单词大写） |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + 空格 |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | 输入两个竖线，将光标移到中间 |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| 任意层 | X + C | 复制 (GUI + C) |
| 任意层 | C + V | 粘贴 (GUI + V) |
| 任意层 | S + D + F | 保存 (GUI + S) |

GUI 在 macOS 上为 Command（⌘），在 Windows 上为 Windows 键。表中的快捷键名称按常见 macOS 行为说明。

## Macros

对应组合键触发固件内置宏。DYA Studio 可编辑这版固件的普通键位，内置宏和组合键的按法见这两张表。

| 适用层 | 按键 | 功能 |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · 输入两个竖线，将光标移到中间 |

## 其他按键功能

- **主行修饰键。** 轻按输出字符。按住并按另一半的键时，使用键帽底部显示的修饰键。
- **拇指键。** 内侧左拇指键轻按为 Esc、按住为 Ctrl + Alt + Shift + GUI。内侧右拇指键轻按为 Enter、按住为 Ctrl + Alt + Shift。
- **Auto Shift。** 使用美式键盘布局时，在基础层长按 `/` 输出 `?`。

## 源码与构建

默认键位参考 PandaKB 早期 Forager 键位图。 [早期 Forager 键位图](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

键位和物理布局位于 [`boards/shields/forager`](../../boards/shields/forager)，构建矩阵位于 [`build.yaml`](../../build.yaml)。将改动推送到 GitHub 可自动触发 Actions，也可选择 **Run workflow** 手动构建。固件使用 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) 的 RGB LED 状态指示组件。

Super 分支的三个构建都使用 `super_nrf52840_s140_v6` shield，应用分区从 `0x26000` 到 `0xAD000`（不含末址）。在独立的 ZMK 配置中引用该模块时，将 west revision 设为 `super-nrf52840`，并从构建矩阵沿用 board、shield 和 Studio snippet。
