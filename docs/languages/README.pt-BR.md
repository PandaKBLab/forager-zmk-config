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

As atribuições salvas anteriormente no Studio podem continuar tendo prioridade após a gravação. Para usar o novo layout padrão, selecione **Restore Stock Settings** no ZMK Studio. Isso apaga as atribuições personalizadas.

Se o ponteiro não responder por Bluetooth após a atualização, remova o Forager dos dispositivos Bluetooth do computador e faça o pareamento novamente.

## Mapeamento padrão

### Início rápido

| Ação | Como fazer |
| --- | --- |
| Esc | Toque na tecla interna do polegar esquerdo. |
| Tab | Pressione **U + I** juntas em Base. |
| Apagar para a frente | Toque **X + C + V** juntas em Base. |
| Mover o cursor | Segure **Backspace** e use as setas na metade direita. |
| Digitar números ou símbolos | Segure **Space** para acessar Numbers + Symbols. |
| Trocar o perfil Bluetooth | Segure **M + , + .** em Base e pressione **J**, **K** ou **L** na fileira central direita para escolher o perfil **1**, **2** ou **3**. |

As duas versões exibem oito camadas. As seis primeiras usam o layout QWERTY do diagrama PandaKB Forager. As camadas 6 e 7 estão livres.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

O centro da tecla indica a ação de um toque. O texto pequeno embaixo indica a ação ao manter a tecla pressionada. `▽` passa o toque à próxima camada ativa abaixo. As teclas azuis devem ficar pressionadas.

[Explorar o mapeamento interativo](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
As abas da visualização interativa permitem abrir qualquer uma das oito camadas.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Camada usada por padrão para digitar.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Segure **Backspace**, a tecla externa do polegar esquerdo.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Segure **Space**, a tecla externa do polegar direito.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Segure **M + , + .** em Base. As posições **J**, **K** e **L** à direita selecionam os perfis Bluetooth 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Segure **X + C + V** em Base. A metade direita controla o ponteiro, a rolagem, o volume e a reprodução.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Esta camada contém funções do Bluetooth e do carregador de inicialização. No Studio, atribua uma tecla que ative **System** enquanto estiver pressionada.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Camadas personalizadas

As teclas das camadas 6 e 7 são transparentes (`▽`). Atribua funções no Studio e configure em uma camada existente uma tecla de acesso.

<a name="layer-6"></a>

#### 6 · Layer 6

Vazia por padrão.

<a name="layer-7"></a>

#### 7 · Layer 7

Vazia por padrão.

## Combos

Pressione as teclas indicadas ao mesmo tempo na camada correspondente. As letras identificam as posições em Base.

![Combos](../keymap/combos.svg)

| Camada | Teclas | Ação |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Toque** Delete · **Segure** Media + Mouse |
| Base | M + , + . | **Toque** GUI + Space · **Segure** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + Espaço |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Inserir duas barras verticais e colocar o cursor entre elas |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Todas | X + C | Copiar (GUI + C) |
| Todas | C + V | Colar (GUI + V) |
| Todas | S + D + F | Salvar (GUI + S) |

GUI é Command (⌘) no macOS e a tecla Windows no Windows. Os nomes dos atalhos indicam a ação usual no macOS.

## Macros

Os combos correspondentes executam estes macros integrados. O DYA Studio edita atribuições comuns de teclas. As tabelas descrevem os combos e macros incluídos.

| Camada | Teclas | Ação |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Inserir duas barras verticais e colocar o cursor entre elas |

## Outras funções das teclas

- **Modificadores da fileira central.** Toque para digitar o caractere. Segure e pressione na outra metade para usar o modificador indicado.
- **Teclas de polegar.** As internas enviam Esc e Enter com um toque, Ctrl + Alt + Shift + GUI e Ctrl + Alt + Shift ao segurá-las.
- **Auto Shift.** Segure `/` em Base para digitar `?` no layout dos EUA.

## Código-fonte e compilações

O mapeamento padrão segue o layout anterior do PandaKB Forager. [Diagrama anterior do Forager](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

O mapeamento das teclas e o layout físico estão em [`boards/shields/forager`](../../boards/shields/forager). A matriz de compilação está em [`build.yaml`](../../build.yaml). Envie as alterações para acionar o GitHub Actions ou inicie uma compilação manualmente com Run workflow. O teclado usa o indicador de status de LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

No branch Super, o shield `super_nrf52840_s140_v6` define para as três compilações a região da aplicação de `0x26000` até `0xAD000`, sem incluir o endereço final. Para usar o módulo em outra configuração do ZMK, defina a revisão do west como `super-nrf52840` e reutilize a placa, os shields e o snippet do Studio da matriz.
