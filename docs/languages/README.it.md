# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · **Italiano** · [Русский](README.ru.md) · [Polski](README.pl.md)

Firmware ZMK per la [tastiera divisa Forager a 34 tasti](https://github.com/carrefinho/forager). La metà sinistra funge da unità centrale e si collega al computer. La metà destra comunica con la sinistra senza fili.

[Assegnazione predefinita e guida rapida](#assegnazione-predefinita)

## Scegliere il firmware

Se non sai quale controller hai, premi due volte rapidamente il pulsante RESET e apri `INFO_UF2.TXT` sull’unità di avvio.

| Controller e bootloader | Branch | Metà sinistra | Metà destra |
| --- | --- | --- | --- |
| Seeed Studio XIAO nRF52840 originale, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 con piedinatura XIAO, unità di avvio `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

La scheda Super supportata riporta `nRF52840-nicenano` come Board-ID. Verifica anche che la disposizione fisica dei pin sia XIAO.

## Installare il firmware su entrambe le metà

![Le frecce rosse indicano i pulsanti RESET accanto a ciascuna porta USB-C](../images/forager-reset.svg)

1. Apri una compilazione riuscita di GitHub Actions per il tuo branch. Scarica l’artefatto `firmware` ed estrai il contenuto dello ZIP.
2. Collega la metà sinistra con un cavo USB dati. Premi due volte rapidamente il pulsante RESET accanto alla porta USB-C. Le frecce rosse nell’illustrazione indicano i pulsanti RESET.
3. Copia il file `.uf2` della metà sinistra sull’unità di avvio e attendi che la tastiera si riavvii. Ripeti l’operazione per la metà destra usando il suo file `.uf2`.
4. Ricollega la metà sinistra al computer e verifica che entrambe le metà funzionino durante la digitazione.

Usa l’immagine separata `settings-reset-*.uf2` solo per il ripristino. Cancella le impostazioni salvate, compresi gli abbinamenti Bluetooth. In seguito, installa di nuovo l’immagine corrispondente della tastiera.

Per ripristinare l’abbinamento tra le due metà, cancella le impostazioni di entrambe prima di reinstallare il firmware normale. Segui la procedura ufficiale di ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Modificare l’assegnazione dei tasti

Collega la metà sinistra con un cavo USB dati. Apri [ZMK Studio](https://zmk.studio/) o [DYA Studio](https://studio.dya.cormoran.works/) in un browser compatibile, seleziona la porta seriale USB della tastiera e salva le modifiche. Entrambi gli editor usano il protocollo di assegnazione dei tasti di ZMK Studio su USB. Puoi iniziare a modificare i tasti senza un gesto di sblocco. Usa Chrome o Edge per il collegamento USB dal browser.

Se dopo l'installazione compare ancora la mappa salvata, seleziona **Restore Stock Settings** in ZMK Studio per ripristinare la mappa predefinita.

## Assegnazione predefinita

### Guida rapida

| Cosa vuoi fare | Come fare |
| --- | --- |
| Spostare il cursore | Tieni premuta la **barra spaziatrice (Space)** con il pollice destro e usa le frecce sulla metà destra. |
| Digitare numeri o simboli | Tieni premuto **Backspace** con il pollice sinistro e usa il livello dei simboli. |
| Cambiare dispositivo Bluetooth | Tieni premuti **Backspace e la barra spaziatrice** insieme, quindi premi **BT 1–4** sulla riga superiore della metà sinistra. |

L’etichetta al centro indica la pressione breve e quella piccola in basso la pressione prolungata. `▽` nell’immagine e `—` nella tabella indicano che il tasto usa la funzione del livello attivo sottostante più vicino. I tasti in azzurro indicano quali tasti tenere premuti per attivare il livello.

[Esplora l’assegnazione interattiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Entrambe le versioni hanno quattro livelli. Le tabelle mostrano i tasti da sinistra a destra dal punto di vista di chi digita.

### 0 · Base (QWERTY)

Questo è il livello predefinito per la digitazione.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>Visualizza le posizioni dei tasti in formato testo</summary>

| Fila | Metà sinistra | Metà destra |
| --- | --- | --- |
| Superiore | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Centrale | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Inferiore | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Pollici | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigazione

Tieni premuta la **barra spaziatrice (Space)** con il pollice destro.

![Navigazione](../keymap/navigation.svg)

<details>
<summary>Visualizza le posizioni dei tasti in formato testo</summary>

| Fila | Metà sinistra | Metà destra |
| --- | --- | --- |
| Superiore | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Centrale | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Inferiore | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Pollici | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Simboli

Tieni premuto **Backspace** con il pollice sinistro.

![Simboli](../keymap/symbols.svg)

<details>
<summary>Visualizza le posizioni dei tasti in formato testo</summary>

| Fila | Metà sinistra | Metà destra |
| --- | --- | --- |
| Superiore | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Centrale | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Inferiore | — — — — — | — — — — <kbd>Enter</kbd> |
| Pollici | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Regolazioni

Tieni premuti contemporaneamente **Backspace** con il pollice sinistro e la **barra spaziatrice (Space)** con il destro.

![Regolazioni](../keymap/adjust.svg)

<details>
<summary>Visualizza le posizioni dei tasti in formato testo</summary>

| Fila | Metà sinistra | Metà destra |
| --- | --- | --- |
| Superiore | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Centrale | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Inferiore | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Pollici | — — | — — |

</details>

GUI corrisponde al tasto Windows su Windows e a Comando (⌘) su macOS. BT 1–4 sono i profili Bluetooth. Clear BT cancella gli abbinamenti salvati.

## Tasti dei pollici e scorciatoie

- Tieni premuto Maiusc e premi brevemente Backspace per inviare Alt + Backspace (Opzione + Backspace su macOS).
- Sul livello Simboli, premi brevemente un tasto con due caratteri per inserire il primo o tienilo premuto per inserire il carattere con Maiusc. I modificatori monouso si applicano al tasto successivo. Le coppie di caratteri sono mostrate per la disposizione statunitense.
- Adjust rimane attivo finché Navigation e Symbols sono attivi contemporaneamente.

## Codice sorgente e compilazioni

L’assegnazione dei tasti e il layout fisico si trovano in [`boards/shields/forager`](../../boards/shields/forager). La matrice di compilazione si trova in [`build.yaml`](../../build.yaml). Esegui il push delle modifiche per attivare GitHub Actions o avvia una compilazione manualmente con Run workflow. La tastiera usa l’indicatore di stato a LED RGB di [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Nel ramo Super, lo shield `super_nrf52840_s140_v6` imposta per tutte e tre le build l’area applicativa da `0x26000` incluso a `0xAD000` escluso. Per usare il modulo in una configurazione ZMK separata, imposta la revisione di west su `super-nrf52840` e riutilizza scheda, shield e snippet di Studio dalla matrice di build.
