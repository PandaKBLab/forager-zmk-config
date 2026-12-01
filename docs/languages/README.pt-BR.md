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

Se o Studio ainda mostrar quatro camadas após instalar o firmware, selecione **Add Layer** até que as oito apareçam e salve. As atribuições de teclas atuais serão mantidas.

Para restaurar o layout de fábrica, selecione **Restore Stock Settings** no ZMK Studio. Isso redefine suas atribuições de teclas personalizadas.

## Mapeamento padrão

### Início rápido

| O que você quer fazer | Como fazer |
| --- | --- |
| Mover o cursor | Mantenha **Espaço (Space)** pressionado com o polegar direito e use as setas da metade direita. |
| Digitar números ou símbolos | Mantenha **Backspace** pressionado com o polegar esquerdo e use a camada de símbolos. |
| Trocar de dispositivo Bluetooth | Mantenha **Backspace + Espaço** pressionados ao mesmo tempo e pressione **BT 1–4** na fileira superior da metade esquerda. |

As duas versões mostram as oito camadas por padrão. As camadas 0–3 seguem o padrão original do Forager, com Colemak-DH como camada base.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

O centro da tecla indica a ação de um toque. O texto pequeno embaixo indica a ação ao manter a tecla pressionada. `▽` passa o toque à próxima camada ativa abaixo. As teclas azuis devem ficar pressionadas.

[Explorar o mapeamento interativo](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
As abas da visualização interativa permitem abrir qualquer uma das oito camadas.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Esta é a camada padrão de digitação.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navegação

Mantenha **Espaço (Space)** pressionado com o polegar direito.

![Navegação](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Símbolos

Mantenha **Backspace** pressionado com o polegar esquerdo.

![Símbolos](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Ajustes

Mantenha **Backspace** com o polegar esquerdo e **Espaço (Space)** com o direito pressionados ao mesmo tempo.

![Ajustes](../keymap/adjust.svg)

GUI é a tecla Windows no Windows e Command (⌘) no macOS. BT 1–4 são perfis Bluetooth. Clear BT limpa os pareamentos salvos.

<a name="reserved-layers"></a>

### 4–7 · Camadas personalizadas

As camadas 4–7 aparecem por padrão. Todas as teclas são transparentes (`▽`) e passam o toque à próxima camada ativa abaixo. Atribua as teclas no ZMK Studio ou DYA Studio e configure, em uma camada existente, uma tecla para ativar a camada personalizada.

<a name="layer-4"></a>

#### 4 · Layer 4

Vazia por padrão.

<a name="layer-5"></a>

#### 5 · Layer 5

Vazia por padrão.

<a name="layer-6"></a>

#### 6 · Layer 6

Vazia por padrão.

<a name="layer-7"></a>

#### 7 · Layer 7

Vazia por padrão.

## Combos

O mapeamento padrão não tem combinações ZMK dedicadas. Segure Backspace com o polegar esquerdo e Espaço com o direito ao mesmo tempo para ativar a camada condicional Adjust.

## Macros

O mapeamento padrão não tem macros de execução.

## Outras funções das teclas

- **Modificadores da fileira de repouso.** Toque para digitar a letra. Segure a tecla ao apertar uma tecla da metade oposta para usar o modificador indicado embaixo.
- **Smart Shift.** Toque em uma das teclas internas de polegar para aplicar Shift à próxima tecla. Acione Smart Shift quando Shift já estiver ativo para ligar Caps Word.
- **Auto Shift.** Toque para digitar o caractere principal. Segure para digitar o caractere indicado embaixo. Os sinais de pontuação dos diagramas seguem o padrão dos Estados Unidos.
- **Modificadores de uso único.** Em Symbols, toque em Sticky Ctrl, Alt, GUI ou Ctrl+Alt para aplicar o modificador à próxima tecla.
- Mantenha Shift pressionado e toque em Backspace para enviar Alt + Backspace (Option + Backspace no macOS).

## Código-fonte e compilações

O mapeamento padrão segue o layout original do Forager publicado por carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

O mapeamento das teclas e o layout físico estão em [`boards/shields/forager`](../../boards/shields/forager). A matriz de compilação está em [`build.yaml`](../../build.yaml). Envie as alterações para acionar o GitHub Actions ou inicie uma compilação manualmente com Run workflow. O teclado usa o indicador de status de LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

No branch Super, o shield `super_nrf52840_s140_v6` define para as três compilações a região da aplicação de `0x26000` até `0xAD000`, sem incluir o endereço final. Para usar o módulo em outra configuração do ZMK, defina a revisão do west como `super-nrf52840` e reutilize a placa, os shields e o snippet do Studio da matriz.
