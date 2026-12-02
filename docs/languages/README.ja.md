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

書き込み後も以前 Studio で保存した割り当てが優先される場合があります。新版の既定配列を使うには、ZMK Studio で **Restore Stock Settings** を選びます。カスタム割り当てが消去されます。

更新後に Bluetooth 接続でポインターが動かない場合は、コンピューターの Bluetooth 設定から Forager を削除して再ペアリングしてください。

## 既定のキーマップ

### クイックスタート

| 操作 | 押すキー |
| --- | --- |
| Esc | 左手の内側の親指キーをタップします。 |
| Tab | Base で **U + I** を同時に押します。 |
| 前方削除（Delete） | Base で **X + C + V** を同時にタップします。 |
| カーソル移動 | **Backspace** を押しながら右側の矢印キーを使います。 |
| 数字・記号の入力 | **Space** を押しながら Numbers + Symbols を使います。 |
| Bluetooth プロファイルの切り替え | Base で **M + , + .** を押しながら、右ホーム列の **J**・**K**・**L** でプロファイル **1**・**2**・**3** を選びます。 |

両方のビルドで8レイヤーを表示します。最初の6レイヤーは図にある PandaKB Forager の QWERTY 配列です。レイヤー6と7は空きレイヤーです。

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

キー中央は短く押したとき、下部の小さな文字は長押ししたときの動作です。`▽` は下位の有効なレイヤーに入力を渡します。水色は押し続けるキーを示します。

[インタラクティブなキーマップを見る](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
インタラクティブビューアーのタブで、8 レイヤーのどれでも表示できます。

<a name="layer-0"></a>

### 0 · Base (QWERTY)

通常の入力に使用します。

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

左手外側の親指キー **Backspace** を長押しします。

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

右手外側の親指キー **Space** を長押しします。

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Base で **M + , + .** を長押しします。右ホーム列の **J**・**K**・**L** の位置で Bluetooth プロファイル1〜3を選びます。

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Base で **X + C + V** を長押しします。右側でポインター、スクロール、音量、メディアを操作できます。

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

System レイヤーには Bluetooth 管理とブートローダーの操作があります。既定の配列では切り替えキーが未割当です。必要に応じて Studio で **System** に切り替えるキーを割り当ててください。

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · カスタムレイヤー

レイヤー6と7の全キーは透過（`▽`）で、下位の有効なレイヤーの動作を使います。Studio でキーを割り当て、既存レイヤーからの切り替えキーを設定してください。

<a name="layer-6"></a>

#### 6 · Layer 6

既定では空きレイヤーです。

<a name="layer-7"></a>

#### 7 · Layer 7

既定では空きレイヤーです。

## Combos

指定されたレイヤーで物理キーを同時に押します。文字は Base のキー位置を示します。

![Combos](../keymap/combos.svg)

| レイヤー | キー | 動作 |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **タップ** Delete · **長押し** Media + Mouse |
| Base | M + , + . | **タップ** GUI + Space · **長押し** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + Space |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | 縦線2本を入力し、カーソルを間に移動 |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| すべて | X + C | コピー (GUI + C) |
| すべて | C + V | ペースト (GUI + V) |
| すべて | S + D + F | 保存 (GUI + S) |

GUI は macOS の Command（⌘）または Windows キーです。ショートカット名は一般的な macOS の動作を示します。

## Macros

対応するコンボでファームウェア内蔵マクロが動作します。DYA Studio では通常のキー割り当てを編集できます。内蔵マクロとコンボは以下の表で確認できます。

| レイヤー | キー | 動作 |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · 縦線2本を入力し、カーソルを間に移動 |

## その他のキー動作

- **ホーム列修飾キー。** タップで文字を入力します。反対側のキーと組み合わせて長押しすると、表示された修飾キーになります。
- **親指キー。** 内側の左・右親指キーのタップはそれぞれ Esc・Enter、長押しは Ctrl + Alt + Shift + GUI・Ctrl + Alt + Shift です。
- **Auto Shift。** US 配列では Base の `/` を長押しすると `?` を入力します。

## ソースコードとビルド

既定のキーマップは以前の PandaKB Forager 配列に従います。 [以前の Forager キーマップ図](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

キーマップと物理レイアウトは [`boards/shields/forager`](../../boards/shields/forager)、ビルドマトリックスは [`build.yaml`](../../build.yaml) にあります。変更をプッシュすると GitHub Actions が実行されます。**Run workflow** での手動ビルドにも対応します。ファームウェアは [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) の RGB LED ステータスウィジェットを使用します。

Super ブランチでは、`super_nrf52840_s140_v6` シールドが 3 つのビルドすべてで `0x26000` 以上 `0xAD000` 未満をアプリケーション領域に設定します。別の ZMK 設定で Super モジュールを使う場合は west revision を `super-nrf52840` に設定し、ビルドマトリックスの board、shield、Studio snippet を使います。
