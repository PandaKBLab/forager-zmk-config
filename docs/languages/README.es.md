# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Español** · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

Firmware ZMK para el [teclado dividido Forager de 34 teclas](https://github.com/carrefinho/forager). La mitad izquierda se conecta al ordenador como central. La mitad derecha se comunica de forma inalámbrica con la izquierda.

[Asignación predeterminada e inicio rápido](#asignación-de-teclas-predeterminada)

## Elegir el firmware

Si no sabes qué controlador tienes, pulsa dos veces seguidas su botón RESET y abre `INFO_UF2.TXT` en la unidad de arranque.

| Controlador y gestor de arranque | Rama | Mitad izquierda | Mitad derecha |
| --- | --- | --- | --- |
| Seeed Studio XIAO nRF52840 original, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 con distribución de pines XIAO, unidad de arranque `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

El controlador Super compatible indica `nRF52840-nicenano` como Board-ID. Comprueba también que la distribución física de pines sea XIAO.

## Instalar el firmware en ambas mitades

![Las flechas rojas apuntan a los botones RESET junto a cada puerto USB-C](../images/forager-reset.svg)

1. Abre una compilación correcta de GitHub Actions en tu rama. Descarga el artefacto `firmware` y descomprime el ZIP.
2. Conecta la mitad izquierda con un cable USB de datos. Pulsa rápidamente dos veces el botón RESET junto al puerto USB-C. Las flechas rojas de la ilustración señalan los botones RESET.
3. Copia el archivo `.uf2` izquierdo correspondiente en la unidad de arranque y espera a que el teclado se reinicie. Repite con la mitad derecha y su archivo `.uf2` correspondiente.
4. Vuelve a conectar la mitad izquierda al ordenador y comprueba que puedas escribir con ambas mitades.

Usa la imagen independiente `settings-reset-*.uf2` solo para recuperación. Borra los ajustes guardados, incluidos los emparejamientos Bluetooth. Después, vuelve a instalar la imagen correspondiente del teclado.

Para recuperar el emparejamiento entre mitades, borra primero los ajustes de las dos mitades y vuelve a instalar el firmware normal. Sigue el procedimiento oficial de ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Editar la asignación de teclas

Conecta la mitad izquierda con un cable USB de datos. Abre [ZMK Studio](https://zmk.studio/) o [DYA Studio](https://studio.dya.cormoran.works/) en un navegador compatible, selecciona el puerto serie USB del teclado y guarda los cambios. Ambos editores usan el protocolo de asignación de teclas de ZMK Studio a través de USB. Puedes editar directamente sin realizar un gesto de desbloqueo. Usa Chrome o Edge para conectar por USB desde el navegador.

Si Studio sigue mostrando cuatro capas tras instalar el firmware, selecciona **Add Layer** hasta que aparezcan las ocho y guarda los cambios. Se conservarán las asignaciones actuales.

Las asignaciones guardadas antes en Studio pueden seguir teniendo prioridad tras instalar el firmware. Para usar la nueva asignación predeterminada, elige **Restore Stock Settings** en ZMK Studio. Esto borra las asignaciones personalizadas.

Si el puntero no responde por Bluetooth después de actualizar, elimina Forager en los ajustes Bluetooth del ordenador y vuelve a emparejarlo.

## Asignación de teclas predeterminada

### Inicio rápido

| Acción | Cómo hacerlo |
| --- | --- |
| Esc | Pulsa brevemente la tecla interior del pulgar izquierdo. |
| Tab | Pulsa **U + I** a la vez en Base. |
| Borrar hacia delante | Pulsa brevemente **X + C + V** a la vez en Base. |
| Mover el cursor | Mantén **Backspace** y usa las flechas de la mitad derecha. |
| Escribir números o símbolos | Mantén **Space** para usar Numbers + Symbols. |
| Cambiar de perfil Bluetooth | Mantén **M + , + .** en Base y pulsa **J**, **K** o **L** en la fila central derecha para elegir el perfil **1**, **2** o **3**. |

Ambas versiones muestran ocho capas. Las seis primeras usan la distribución QWERTY del diagrama de PandaKB Forager. Las capas 6 y 7 están libres.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

El centro de la tecla indica qué hace al pulsarla brevemente. El texto pequeño de abajo indica qué hace al mantenerla pulsada. `▽` remite a la siguiente capa activa inferior. Las teclas azules se deben mantener pulsadas.

[Explorar la asignación interactiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Las pestañas del visor interactivo permiten abrir cualquiera de las ocho capas.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Capa predeterminada para escribir.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Mantén **Backspace**, la tecla exterior del pulgar izquierdo.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Mantén **Space**, la tecla exterior del pulgar derecho.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Mantén **M + , + .** en Base. Las posiciones **J**, **K** y **L** a la derecha seleccionan los perfiles Bluetooth 1–3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Mantén **X + C + V** en Base. La mitad derecha controla el puntero, el desplazamiento, el volumen y la reproducción.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Esta capa incluye funciones de Bluetooth y del gestor de arranque. En Studio, asigna una tecla que active **System** mientras la mantienes pulsada.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Capas personalizadas

Las teclas de las capas 6 y 7 son transparentes (`▽`). Asígnales funciones en Studio y configura una tecla de acceso en una capa existente.

<a name="layer-6"></a>

#### 6 · Layer 6

Vacía de forma predeterminada.

<a name="layer-7"></a>

#### 7 · Layer 7

Vacía de forma predeterminada.

## Combos

Pulsa a la vez las teclas físicas en la capa indicada. Las letras se refieren a su posición en Base.

![Combos](../keymap/combos.svg)

| Capa | Teclas | Acción |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Pulsación breve** Delete · **Mantener** Media + Mouse |
| Base | M + , + . | **Pulsación breve** GUI + Space · **Mantener** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Mayús + GUI + Espacio |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Insertar dos barras verticales y dejar el cursor entre ellas |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Todas | X + C | Copiar (GUI + C) |
| Todas | C + V | Pegar (GUI + V) |
| Todas | S + D + F | Guardar (GUI + S) |

GUI es Comando (⌘) en macOS y la tecla Windows en Windows. Los nombres de los atajos describen su acción habitual en macOS.

## Macros

Los combos correspondientes ejecutan estas macros integradas. DYA Studio permite editar las asignaciones normales. Las tablas indican los combos y macros incluidos.

| Capa | Teclas | Acción |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Insertar dos barras verticales y dejar el cursor entre ellas |

## Otras funciones de las teclas

- **Modificadores en la fila central.** Pulsa brevemente para escribir el carácter. Mantén la tecla al pulsar en la otra mitad para usar el modificador indicado.
- **Teclas de pulgar.** Las dos interiores envían Esc y Enter con una pulsación breve, Ctrl + Alt + Mayús + GUI y Ctrl + Alt + Mayús al mantenerlas.
- **Auto Shift.** Mantén `/` en Base para escribir `?` con la distribución estadounidense.

## Código fuente y compilaciones

La asignación predeterminada sigue la distribución anterior de PandaKB Forager. [Diagrama anterior de Forager](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

La asignación de teclas y la disposición física están en [`boards/shields/forager`](../../boards/shields/forager). La matriz de compilación está en [`build.yaml`](../../build.yaml). Sube los cambios para activar GitHub Actions o inicia una compilación manualmente con Run workflow. El teclado usa el indicador de estado LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

En la rama Super, el shield `super_nrf52840_s140_v6` selecciona para las tres compilaciones la región de aplicación desde `0x26000` hasta `0xAD000`, sin incluir la dirección final. Para usar el módulo desde otra configuración de ZMK, define la revisión de west como `super-nrf52840` y reutiliza la placa, los shields y el snippet de Studio de la matriz.
