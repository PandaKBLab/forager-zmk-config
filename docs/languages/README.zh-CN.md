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

如需恢复出厂布局，可在 ZMK Studio 中选择 **Restore Stock Settings**。这会重置自定义键位。

## 默认键位

### 快速上手

| 想做什么 | 怎么按 |
| --- | --- |
| 使用方向键 | 按住右拇指的 **空格（Space）**，再按右半的方向键。 |
| 输入数字或符号 | 按住左拇指的 **退格（Backspace）**，再按 Symbols 层的对应按键。 |
| 切换蓝牙设备 | 同时按住 **退格 + 空格**，再按左半上排的 **BT 1–4**。 |

两个分支默认都显示全部八层。第 0–3 层沿用原版 Forager 的默认键位，基础层采用 Colemak-DH。

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

键帽中央显示轻按功能，底部的小字显示长按功能。`▽` 表示沿用下方最近的激活层。浅蓝色标出需要持续按住的键。

[交互查看键位](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
在交互查看器中，可通过标签打开八层中的任意一层。

<a name="layer-0"></a>

### 0 · Base（Colemak-DH 基础层）

日常打字使用的默认层。

![Base（Colemak-DH 基础层）](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation（导航层）

按住右拇指的 **空格（Space）**。

![Navigation（导航层）](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols（符号层）

按住左拇指的 **退格（Backspace）**。

![Symbols（符号层）](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust（设置层）

同时按住左拇指的 **退格（Backspace）** 和右拇指的 **空格（Space）**。

![Adjust（设置层）](../keymap/adjust.svg)

GUI 在 Windows 上是 Windows 键，在 macOS 上是 Command（⌘）键。BT 1–4 是蓝牙配置，Clear BT 清除已保存的主机配对。

<a name="reserved-layers"></a>

### 4–7 · 自定义层

第 4–7 层默认可见，每个键均为透传（`▽`），按键会交给下方最近的激活层。使用自定义层时，可在 ZMK Studio 或 DYA Studio 直接分配键位，再在已有层上设置一个进入该层的键。

<a name="layer-4"></a>

#### 4 · Layer 4

默认空白。

<a name="layer-5"></a>

#### 5 · Layer 5

默认空白。

<a name="layer-6"></a>

#### 6 · Layer 6

默认空白。

<a name="layer-7"></a>

#### 7 · Layer 7

默认空白。

## Combos

默认键位没有单独配置 ZMK Combos。同时按住左拇指的退格和右拇指的空格，会进入 Adjust 条件层。

## Macros

默认键位没有配置运行时宏。

## 其他按键功能

- **主行修饰键。** 轻按输出字母，按住并按另一半的键，就会使用键帽底部标出的修饰键。
- **Smart Shift。** 轻按任一内侧拇指键，为下一键加 Shift。Shift 已激活时再按 Smart Shift，会开启 Caps Word。
- **Auto Shift。** 带有两个字符的键，轻按输出主字符，长按输出底部标出的字符。图中的标点按美式键盘布局显示。
- **黏滞修饰键。** 在 Symbols 层轻按 Sticky Ctrl、Alt、GUI 或 Ctrl+Alt，将对应修饰键用于下一键。
- 按住 Shift 再轻按退格，发送 Alt + Backspace（macOS 上为 Option + Backspace）。

## 源码与构建

默认键位参考 carrefinho 发布的原版 Forager 键位。 [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

键位和物理布局位于 [`boards/shields/forager`](../../boards/shields/forager)，构建矩阵位于 [`build.yaml`](../../build.yaml)。将改动推送到 GitHub 可自动触发 Actions，也可选择 **Run workflow** 手动构建。固件使用 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) 的 RGB LED 状态指示组件。

Super 分支的三个构建都使用 `super_nrf52840_s140_v6` shield，应用分区从 `0x26000` 到 `0xAD000`（不含末址）。在独立的 ZMK 配置中引用该模块时，将 west revision 设为 `super-nrf52840`，并从构建矩阵沿用 board、shield 和 Studio snippet。
