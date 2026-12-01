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

Per ripristinare la mappa di fabbrica, seleziona **Restore Stock Settings** in ZMK Studio. Le assegnazioni personalizzate verranno ripristinate ai valori predefiniti.

## Assegnazione predefinita

### Guida rapida

| Cosa vuoi fare | Come fare |
| --- | --- |
| Spostare il cursore | Tieni premuta la **barra spaziatrice (Space)** con il pollice destro e usa le frecce sulla metà destra. |
| Digitare numeri o simboli | Tieni premuto **Backspace** con il pollice sinistro e usa il livello dei simboli. |
| Cambiare dispositivo Bluetooth | Tieni premuti **Backspace e la barra spaziatrice** insieme, quindi premi **BT 1–4** sulla riga superiore della metà sinistra. |

Entrambe le versioni mostrano tutti gli otto livelli per impostazione predefinita. I livelli 0–3 seguono l’assegnazione originale di Forager, con Colemak-DH come livello base.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Al centro del tasto è indicata l’azione di una pressione breve. Il testo più piccolo in basso indica l’azione di una pressione prolungata. `▽` passa al livello attivo immediatamente inferiore. I tasti in azzurro vanno tenuti premuti.

[Esplora l’assegnazione interattiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Le schede del visualizzatore interattivo permettono di aprire ciascuno degli otto livelli.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Questo è il livello predefinito per la digitazione.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigazione

Tieni premuta la **barra spaziatrice (Space)** con il pollice destro.

![Navigazione](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Simboli

Tieni premuto **Backspace** con il pollice sinistro.

![Simboli](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Regolazioni

Tieni premuti contemporaneamente **Backspace** con il pollice sinistro e la **barra spaziatrice (Space)** con il destro.

![Regolazioni](../keymap/adjust.svg)

GUI corrisponde al tasto Windows su Windows e a Comando (⌘) su macOS. BT 1–4 sono i profili Bluetooth. Clear BT cancella gli abbinamenti salvati.

<a name="reserved-layers"></a>

### 4–7 · Livelli personalizzati

I livelli 4–7 sono visibili per impostazione predefinita. Tutti i tasti sono trasparenti (`▽`) e passano l’input al livello attivo immediatamente inferiore. Assegna i tasti in ZMK Studio o DYA Studio e configura su un livello esistente un tasto che attivi il livello personalizzato.

<a name="layer-4"></a>

#### 4 · Layer 4

Vuoto per impostazione predefinita.

<a name="layer-5"></a>

#### 5 · Layer 5

Vuoto per impostazione predefinita.

<a name="layer-6"></a>

#### 6 · Layer 6

Vuoto per impostazione predefinita.

<a name="layer-7"></a>

#### 7 · Layer 7

Vuoto per impostazione predefinita.

## Combos

L’assegnazione predefinita non contiene combinazioni ZMK dedicate. Tieni premuti insieme Backspace con il pollice sinistro e Spazio con quello destro per attivare il livello condizionale Adjust.

## Macros

L’assegnazione predefinita non contiene macro di esecuzione.

## Altre funzioni dei tasti

- **Modificatori della riga di riposo.** Premi brevemente per digitare la lettera. Tieni premuto il tasto mentre premi un tasto della metà opposta per usare il modificatore indicato in basso.
- **Smart Shift.** Premi brevemente uno dei tasti interni del pollice per applicare Maiusc al tasto successivo. Premi Smart Shift con Maiusc attivo per attivare Caps Word.
- **Auto Shift.** Premi brevemente per il carattere principale. Tieni premuto per il carattere mostrato in basso. I segni di punteggiatura nei diagrammi seguono la disposizione statunitense.
- **Modificatori monouso.** In Symbols, premi Sticky Ctrl, Alt, GUI o Ctrl+Alt per applicarlo al tasto successivo.
- Tieni premuto Maiusc e premi brevemente Backspace per inviare Alt + Backspace (Opzione + Backspace su macOS).

## Codice sorgente e compilazioni

L’assegnazione predefinita segue il layout originale di Forager pubblicato da carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

L’assegnazione dei tasti e il layout fisico si trovano in [`boards/shields/forager`](../../boards/shields/forager). La matrice di compilazione si trova in [`build.yaml`](../../build.yaml). Esegui il push delle modifiche per attivare GitHub Actions o avvia una compilazione manualmente con Run workflow. La tastiera usa l’indicatore di stato a LED RGB di [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Nel ramo Super, lo shield `super_nrf52840_s140_v6` imposta per tutte e tre le build l’area applicativa da `0x26000` incluso a `0xAD000` escluso. Per usare il modulo in una configurazione ZMK separata, imposta la revisione di west su `super-nrf52840` e riutilizza scheda, shield e snippet di Studio dalla matrice di build.
