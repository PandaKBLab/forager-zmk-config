# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · **Português (Brasil)** · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

Firmware ZMK para o [teclado dividido Forager de 34 teclas](https://github.com/carrefinho/forager). A metade esquerda é a central e se conecta ao computador. A metade direita se comunica sem fio com a esquerda.

[Mapeamento padrão e início rápido](#mapeamento-padrão)

## Escolha o firmware

Se não souber qual é o controlador, pressione duas vezes seguidas o botão RESET e abra `INFO_UF2.TXT` na unidade de inicialização.

| Controlador e bootloader | Branch | Metade esquerda | Metade direita |
| --- | --- | --- | --- |
| Seeed Studio XIAO nRF52840 original, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 com pinagem XIAO, unidade de inicialização `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

A placa Super compatível informa `nRF52840-nicenano` como Board-ID. Confira também se a pinagem física é XIAO.

## Grave o firmware nas duas metades

![As setas vermelhas apontam para os botões RESET ao lado de cada porta USB-C](../images/forager-reset.svg)

1. Abra uma compilação bem-sucedida do GitHub Actions na sua branch. Baixe o artefato `firmware` e extraia o ZIP.
2. Conecte a metade esquerda com um cabo USB de dados. Pressione rapidamente duas vezes o botão RESET ao lado da porta USB-C. As setas vermelhas da ilustração indicam os botões RESET.
3. Copie o arquivo `.uf2` correspondente à metade esquerda para a unidade de inicialização e aguarde o teclado reiniciar. Repita o processo com a metade direita e seu arquivo `.uf2` correspondente.
4. Reconecte a metade esquerda ao computador e teste a digitação nas duas metades.

Use a imagem separada `settings-reset-*.uf2` apenas para recuperação. Ela apaga as configurações salvas, incluindo os pareamentos Bluetooth. Depois, grave novamente a imagem correspondente do teclado.

Para restaurar o pareamento entre as metades, limpe as configurações de ambas antes de reinstalar o firmware normal. Siga o procedimento oficial do ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Edite o mapeamento das teclas

Conecte a metade esquerda com um cabo USB de dados. Abra [ZMK Studio](https://zmk.studio/) ou [DYA Studio](https://studio.dya.cormoran.works/) em um navegador compatível, selecione a porta serial USB do teclado e salve as alterações. Os dois editores usam o protocolo de mapeamento de teclas do ZMK Studio via USB. Você pode editar diretamente, sem gesto de desbloqueio. Use Chrome ou Edge para conectar por USB no navegador.

Se o mapa salvo continuar aparecendo após instalar o firmware, selecione **Restore Stock Settings** no ZMK Studio para restaurar o mapa padrão.

## Mapeamento padrão

### Início rápido

| O que você quer fazer | Como fazer |
| --- | --- |
| Mover o cursor | Mantenha **Espaço (Space)** pressionado com o polegar direito e use as setas da metade direita. |
| Digitar números ou símbolos | Mantenha **Backspace** pressionado com o polegar esquerdo e use a camada de símbolos. |
| Trocar de dispositivo Bluetooth | Mantenha **Backspace + Espaço** pressionados ao mesmo tempo e pressione **BT 1–4** na fileira superior da metade esquerda. |

A legenda central indica o toque breve e a legenda pequena na parte de baixo indica a ação ao manter a tecla pressionada. `▽` na imagem e `—` na tabela indicam que a tecla usa a função da próxima camada ativa abaixo. As teclas azuis indicam quais devem ficar pressionadas para acessar a camada.

[Explorar o mapeamento interativo](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

As duas versões têm quatro camadas. As tabelas mostram as teclas da esquerda para a direita, na posição de digitação.

### 0 · Base (QWERTY)

Esta é a camada padrão de digitação.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>Ver as posições das teclas em texto</summary>

| Fileira | Metade esquerda | Metade direita |
| --- | --- | --- |
| Superior | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Central | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Inferior | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Polegares | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navegação

Mantenha **Espaço (Space)** pressionado com o polegar direito.

![Navegação](../keymap/navigation.svg)

<details>
<summary>Ver as posições das teclas em texto</summary>

| Fileira | Metade esquerda | Metade direita |
| --- | --- | --- |
| Superior | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Central | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Inferior | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Polegares | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Símbolos

Mantenha **Backspace** pressionado com o polegar esquerdo.

![Símbolos](../keymap/symbols.svg)

<details>
<summary>Ver as posições das teclas em texto</summary>

| Fileira | Metade esquerda | Metade direita |
| --- | --- | --- |
| Superior | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Central | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Inferior | — — — — — | — — — — <kbd>Enter</kbd> |
| Polegares | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Ajustes

Mantenha **Backspace** com o polegar esquerdo e **Espaço (Space)** com o direito pressionados ao mesmo tempo.

![Ajustes](../keymap/adjust.svg)

<details>
<summary>Ver as posições das teclas em texto</summary>

| Fileira | Metade esquerda | Metade direita |
| --- | --- | --- |
| Superior | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Central | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Inferior | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Polegares | — — | — — |

</details>

GUI é a tecla Windows no Windows e Command (⌘) no macOS. BT 1–4 são perfis Bluetooth. Clear BT limpa os pareamentos salvos.

## Teclas dos polegares e atalhos

- Mantenha Shift pressionado e toque em Backspace para enviar Alt + Backspace (Option + Backspace no macOS).
- Em Símbolos, toque em uma tecla com dois caracteres para inserir o primeiro ou mantenha-a pressionada para inserir o caractere com Shift. Os modificadores de uso único se aplicam à próxima tecla. Os pares de caracteres seguem o layout de teclado dos Estados Unidos.
- Adjust fica ativa enquanto Navigation e Symbols estiverem ativas ao mesmo tempo.

## Código-fonte e compilações

O mapeamento das teclas e o layout físico estão em [`boards/shields/forager`](../../boards/shields/forager). A matriz de compilação está em [`build.yaml`](../../build.yaml). Envie as alterações para acionar o GitHub Actions ou inicie uma compilação manualmente com Run workflow. O teclado usa o indicador de status de LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

No branch Super, o shield `super_nrf52840_s140_v6` define para as três compilações a região da aplicação de `0x26000` até `0xAD000`, sem incluir o endereço final. Para usar o módulo em outra configuração do ZMK, defina a revisão do west como `super-nrf52840` e reutilize a placa, os shields e o snippet do Studio da matriz.
