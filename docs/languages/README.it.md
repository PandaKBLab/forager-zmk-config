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

Se Studio mostra ancora quattro livelli dopo l’installazione del firmware, seleziona **Add Layer** fino a visualizzarne otto, quindi salva. Le assegnazioni attuali vengono mantenute.

Dopo l’installazione, le assegnazioni salvate in precedenza in Studio possono restare prioritarie. Per usare il nuovo layout predefinito, seleziona **Restore Stock Settings** in ZMK Studio. Questa operazione cancella le assegnazioni personalizzate.

Se il puntatore Bluetooth non risponde dopo l’aggiornamento, rimuovi Forager dalle impostazioni Bluetooth del computer e abbinalo di nuovo.

## Assegnazione predefinita

### Guida rapida

| Azione | Tasti da premere |
| --- | --- |
| Esc | Premi brevemente il tasto interno del pollice sinistro. |
| Tab | Premi insieme **U + I** su Base. |
| Eliminare in avanti | Premi brevemente **X + C + V** insieme su Base. |
| Spostare il cursore | Tieni premuto **Backspace** e usa le frecce sulla metà destra. |
| Digitare numeri o simboli | Tieni premuto **Space** per usare Numbers + Symbols. |
| Cambiare profilo Bluetooth | Tieni premuti **M + , + .** su Base e premi **J**, **K** o **L** sulla fila centrale destra per il profilo **1**, **2** o **3**. |

Entrambe le versioni mostrano otto livelli. I primi sei seguono il layout QWERTY del diagramma PandaKB Forager. I livelli 6 e 7 sono liberi.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Al centro del tasto è indicata l’azione di una pressione breve. Il testo più piccolo in basso indica l’azione di una pressione prolungata. `▽` passa al livello attivo immediatamente inferiore. I tasti in azzurro vanno tenuti premuti.

[Esplora l’assegnazione interattiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Le schede del visualizzatore interattivo permettono di aprire ciascuno degli otto livelli.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Livello predefinito per la digitazione.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Tieni premuto **Backspace**, il tasto esterno del pollice sinistro.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Tieni premuto **Space**, il tasto esterno del pollice destro.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Tieni premuti **M + , + .** su Base. Le posizioni **J**, **K** e **L** a destra selezionano i profili Bluetooth 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Tieni premuti **X + C + V** su Base. La metà destra controlla il puntatore, lo scorrimento, il volume e la riproduzione.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Questo livello include le funzioni Bluetooth e del bootloader. In Studio, assegna un tasto che attivi **System** mentre lo tieni premuto.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Livelli personalizzati

I tasti dei livelli 6 e 7 sono trasparenti (`▽`). Assegna loro le funzioni in Studio e configura un tasto di accesso su un livello esistente.

<a name="layer-6"></a>

#### 6 · Layer 6

Vuoto per impostazione predefinita.

<a name="layer-7"></a>

#### 7 · Layer 7

Vuoto per impostazione predefinita.

## Combos

Premi insieme i tasti fisici sul livello indicato. Le lettere identificano le posizioni su Base.

![Combos](../keymap/combos.svg)

| Livello | Tasti | Azione |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Pressione breve** Delete · **Tieni premuto** Media + Mouse |
| Base | M + , + . | **Pressione breve** GUI + Space · **Tieni premuto** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Maiusc + GUI + Spazio |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Inserisce due barre verticali e sposta il cursore tra di esse |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Tutti | X + C | Copia (GUI + C) |
| Tutti | C + V | Incolla (GUI + V) |
| Tutti | S + D + F | Salva (GUI + S) |

GUI è Comando (⌘) su macOS e il tasto Windows su Windows. Le azioni indicate sono quelle tipiche di macOS.

## Macros

Le combinazioni corrispondenti avviano queste macro integrate. DYA Studio permette di modificare le assegnazioni normali. Le tabelle descrivono le combinazioni e le macro integrate.

| Livello | Tasti | Azione |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Inserisce due barre verticali e sposta il cursore tra di esse |

## Altre funzioni dei tasti

- **Modificatori sulla fila centrale.** Premi brevemente per il carattere. Tieni premuto e usa un tasto sull’altra metà per il modificatore indicato.
- **Tasti del pollice.** Una pressione breve dei tasti interni invia Esc o Invio. Una pressione prolungata attiva rispettivamente Ctrl + Alt + Maiusc + GUI e Ctrl + Alt + Maiusc.
- **Auto Shift.** Tieni premuto `/` su Base per digitare `?` con il layout USA.

## Codice sorgente e compilazioni

L’assegnazione predefinita segue il precedente layout di PandaKB Forager. [Diagramma Forager precedente](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

L’assegnazione dei tasti e il layout fisico si trovano in [`boards/shields/forager`](../../boards/shields/forager). La matrice di compilazione si trova in [`build.yaml`](../../build.yaml). Esegui il push delle modifiche per attivare GitHub Actions o avvia una compilazione manualmente con Run workflow. La tastiera usa l’indicatore di stato a LED RGB di [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Nel ramo Super, lo shield `super_nrf52840_s140_v6` imposta per tutte e tre le build l’area applicativa da `0x26000` incluso a `0xAD000` escluso. Per usare il modulo in una configurazione ZMK separata, imposta la revisione di west su `super-nrf52840` e riutilizza scheda, shield e snippet di Studio dalla matrice di build.
