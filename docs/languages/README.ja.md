# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · **日本語** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

[Forager 34 キー分割キーボード](https://github.com/carrefinho/forager)用の ZMK ファームウェアです。左側を PC に接続し、右側は左側と無線で通信します。

[既定のキーマップとクイックスタート](#既定のキーマップ)

## ファームウェアの選択

コントローラーの種類が分からない場合は、RESET ボタンを素早く 2 回押し、ブートドライブの `INFO_UF2.TXT` を開いてください。

| コントローラーとブートローダー | ブランチ | 左側 | 右側 |
| --- | --- | --- | --- |
| 純正 Seeed Studio XIAO nRF52840、S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| XIAO ピン配列の NoLogo Super nRF52840、ブートドライブ `NICENANO`、S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

対応する Super の Board-ID は `nRF52840-nicenano` です。実際のピン配列が XIAO と一致することも確認してください。

## 左右のファームウェアを書き込む

![赤い矢印が左右の USB-C ポートに隣接する RESET ボタンを示す](../images/forager-reset.svg)

1. 対象ブランチの GitHub Actions で成功したビルドを開きます。`firmware` アーティファクトをダウンロードして ZIP を展開します。
2. USB データケーブルで左側を接続します。USB-C ポートの横にある RESET を素早く 2 回押します。図の赤い矢印は RESET の位置です。
3. 左側用の `.uf2` ファイルをブートドライブにコピーし、再起動を待ちます。右側も同様に、右側用の `.uf2` ファイルを書き込みます。
4. 左側を PC に接続し、左右両方で入力できることを確認します。

復旧時のみ、別ファイルの `settings-reset-*.uf2` を使用します。Bluetooth ペアリングを含む保存済み設定が消去されます。その後、該当するキーボード用ファームウェアを再度書き込みます。

左右のペアリングを復旧する場合は、両側の設定を消去してから通常のファームウェアを書き込みます。ZMK の公式リセット手順に従ってください。 [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## キーマップを編集する

USB データケーブルで左側を接続します。対応ブラウザーで [ZMK Studio](https://zmk.studio/) または [DYA Studio](https://studio.dya.cormoran.works/) を開き、キーボードの USB シリアルポートを選択します。編集後に保存してください。どちらも USB 経由で ZMK Studio のキーマッププロトコルを使用します。ロック解除のキー操作なしで編集できます。 ブラウザーから USB に接続するには Chrome または Edge を使用してください。

書き込み後も Studio に 4 レイヤーしか表示されない場合は、**Add Layer（レイヤーを追加）**で 8 レイヤーにしてから保存します。現在のキー割り当ては保持されます。

出荷時の配列に戻すには、ZMK Studio で **Restore Stock Settings** を選びます。カスタムキー割り当てがリセットされます。

## 既定のキーマップ

### クイックスタート

| やりたいこと | 操作 |
| --- | --- |
| カーソルを移動する | 右親指の **Space** を押したまま、右半分の矢印キーを押します。 |
| 数字や記号を入力する | 左親指の **Backspace** を押したまま、Symbols レイヤーで目的のキーを押します。 |
| Bluetooth 接続先を切り替える | 左親指の **Backspace** と右親指の **Space** を同時に押したまま、左半分の最上段にある **BT 1–4** のいずれかを押します。 |

どちらのビルドでも初期状態で 8 レイヤーすべてが表示されます。レイヤー 0〜3 はオリジナルの Forager の既定配列に基づき、ベースは Colemak-DH です。

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

キー中央は短く押したとき、下部の小さな文字は長押ししたときの動作です。`▽` は下位の有効なレイヤーに入力を渡します。水色は押し続けるキーを示します。

[インタラクティブなキーマップを見る](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
インタラクティブビューアーのタブで、8 レイヤーのどれでも表示できます。

<a name="layer-0"></a>

### 0 · Base（Colemak-DH）

通常の入力に使う既定のレイヤーです。

![Base（Colemak-DH）](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation（ナビゲーション）

右親指の **Space** を押している間に使えます。

![Navigation（ナビゲーション）](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols（記号）

左親指の **Backspace** を押している間に使えます。

![Symbols（記号）](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust（設定）

左親指の **Backspace** と右親指の **Space** を同時に押している間に使えます。

![Adjust（設定）](../keymap/adjust.svg)

GUI は Windows では Windows キー、macOS では Command（⌘）キーです。BT 1〜4 は Bluetooth プロファイル、Clear BT は保存済みのペアリングを消去します。

<a name="reserved-layers"></a>

### 4–7 · カスタムレイヤー

レイヤー 4〜7 は初期状態から表示されます。すべてのキーが透過（`▽`）で、入力は下位の有効なレイヤーに渡ります。使用するには、ZMK Studio または DYA Studio でキーを割り当て、既存のレイヤーに切り替え用のキーを設定します。

<a name="layer-4"></a>

#### 4 · Layer 4

初期状態では空白です。

<a name="layer-5"></a>

#### 5 · Layer 5

初期状態では空白です。

<a name="layer-6"></a>

#### 6 · Layer 6

初期状態では空白です。

<a name="layer-7"></a>

#### 7 · Layer 7

初期状態では空白です。

## Combos

既定のキーマップに専用の ZMK コンボはありません。左親指の Backspace と右親指の Space を同時に押し続けると、条件付きレイヤー Adjust が有効になります。

## Macros

既定のキーマップにランタイムマクロはありません。

## その他のキー動作

- **ホーム列の修飾キー。** 短く押すと文字を入力します。押し続けながら反対側のキーを押すと、キー下部に表示された修飾キーが働きます。
- **Smart Shift。** 内側の親指キーをどちらか短く押すと、次のキーに Shift がかかります。Shift が有効な状態で Smart Shift を押すと Caps Word が有効になります。
- **Auto Shift。** 文字が二つあるキーは短く押すと中央の文字、長押しすると下部の文字を入力します。図の記号は米国配列に基づきます。
- **スティッキー修飾キー。** Symbols で Sticky Ctrl、Alt、GUI、または Ctrl+Alt を短く押すと、次のキーにその修飾キーがかかります。
- Shift を押しながら Backspace を短く押すと Alt + Backspace（macOS では Option + Backspace）を送信します。

## ソースコードとビルド

既定のキー配列は、carrefinho が公開したオリジナルの Forager 配列に基づいています。 [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

キーマップと物理レイアウトは [`boards/shields/forager`](../../boards/shields/forager)、ビルドマトリックスは [`build.yaml`](../../build.yaml) にあります。変更をプッシュすると GitHub Actions が実行されます。**Run workflow** での手動ビルドにも対応します。ファームウェアは [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) の RGB LED ステータスウィジェットを使用します。

Super ブランチでは、`super_nrf52840_s140_v6` シールドが 3 つのビルドすべてで `0x26000` 以上 `0xAD000` 未満をアプリケーション領域に設定します。別の ZMK 設定で Super モジュールを使う場合は west revision を `super-nrf52840` に設定し、ビルドマトリックスの board、shield、Studio snippet を使います。
