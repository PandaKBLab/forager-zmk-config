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

書き込み後も保存済みのキーマップが残っている場合は、ZMK Studio の **Restore Stock Settings** で既定のキーマップに戻せます。

## 既定のキーマップ

### クイックスタート

| やりたいこと | 操作 |
| --- | --- |
| カーソルを移動する | 右親指の **Space** を押したまま、右半分の矢印キーを押します。 |
| 数字や記号を入力する | 左親指の **Backspace** を押したまま、Symbols レイヤーで目的のキーを押します。 |
| Bluetooth 接続先を切り替える | 左親指の **Backspace** と右親指の **Space** を同時に押したまま、左半分の最上段にある **BT 1–4** のいずれかを押します。 |

キー中央の表示は短押し、下部の小さな表示は長押しの動作です。図の `▽` と表の `—` は、その下にある有効なレイヤーのうち、最も近いレイヤーの動作を使うことを示します。水色は、そのレイヤーを使うために押し続けるキーを示します。

[インタラクティブなキーマップを見る](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

両方のビルドに 4 つのレイヤーがあります。表はタイピング時の向きで左から右に並べています。

### 0 · Base（QWERTY）

通常の入力に使う既定のレイヤーです。

![Base（QWERTY）](../keymap/base.svg)

<details>
<summary>キーの配置をテキストで見る</summary>

| 行 | 左側 | 右側 |
| --- | --- | --- |
| 上段 | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| 中段 | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| 下段 | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| 親指キー | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation（ナビゲーション）

右親指の **Space** を押している間に使えます。

![Navigation（ナビゲーション）](../keymap/navigation.svg)

<details>
<summary>キーの配置をテキストで見る</summary>

| 行 | 左側 | 右側 |
| --- | --- | --- |
| 上段 | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| 中段 | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| 下段 | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| 親指キー | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbols（記号）

左親指の **Backspace** を押している間に使えます。

![Symbols（記号）](../keymap/symbols.svg)

<details>
<summary>キーの配置をテキストで見る</summary>

| 行 | 左側 | 右側 |
| --- | --- | --- |
| 上段 | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| 中段 | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| 下段 | — — — — — | — — — — <kbd>Enter</kbd> |
| 親指キー | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Adjust（設定）

左親指の **Backspace** と右親指の **Space** を同時に押している間に使えます。

![Adjust（設定）](../keymap/adjust.svg)

<details>
<summary>キーの配置をテキストで見る</summary>

| 行 | 左側 | 右側 |
| --- | --- | --- |
| 上段 | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| 中段 | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| 下段 | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| 親指キー | — — | — — |

</details>

GUI は Windows では Windows キー、macOS では Command（⌘）キーです。BT 1〜4 は Bluetooth プロファイル、Clear BT は保存済みのペアリングを消去します。

## 親指キーとショートカット

- Shift を押しながら Backspace を短く押すと Alt + Backspace（macOS では Option + Backspace）を送信します。
- Symbols で文字が 2 つ表示されたキーは、短く押すと前の文字、押し続けると Shift 付きの文字を入力します。表は米国配列に基づきます。スティッキー修飾キーは次のキーに適用されます。
- Navigation と Symbols の両方が有効な間、Adjust が有効になります。

## ソースコードとビルド

キーマップと物理レイアウトは [`boards/shields/forager`](../../boards/shields/forager)、ビルドマトリックスは [`build.yaml`](../../build.yaml) にあります。変更をプッシュすると GitHub Actions が実行されます。**Run workflow** での手動ビルドにも対応します。ファームウェアは [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget) の RGB LED ステータスウィジェットを使用します。

Super ブランチでは、`super_nrf52840_s140_v6` シールドが 3 つのビルドすべてで `0x26000` 以上 `0xAD000` 未満をアプリケーション領域に設定します。別の ZMK 設定で Super モジュールを使う場合は west revision を `super-nrf52840` に設定し、ビルドマトリックスの board、shield、Studio snippet を使います。
