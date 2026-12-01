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

Para restaurar la distribución de fábrica, selecciona **Restore Stock Settings** en ZMK Studio. Se restablecerán tus asignaciones personalizadas.

## Asignación de teclas predeterminada

### Inicio rápido

| Qué quieres hacer | Cómo hacerlo |
| --- | --- |
| Mover el cursor | Mantén pulsada la **barra espaciadora (Space)** con el pulgar derecho y usa las flechas de la mitad derecha. |
| Escribir números o símbolos | Mantén pulsado **Retroceso (Backspace)** con el pulgar izquierdo y usa la capa de símbolos. |
| Cambiar de dispositivo Bluetooth | Mantén pulsados **Retroceso y la barra espaciadora** a la vez y después pulsa **BT 1–4** en la fila superior de la mitad izquierda. |

Ambas versiones muestran las ocho capas de forma predeterminada. Las capas 0–3 siguen la configuración original de Forager, con Colemak-DH como capa base.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

El centro de la tecla indica qué hace al pulsarla brevemente. El texto pequeño de abajo indica qué hace al mantenerla pulsada. `▽` remite a la siguiente capa activa inferior. Las teclas azules se deben mantener pulsadas.

[Explorar la asignación interactiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Las pestañas del visor interactivo permiten abrir cualquiera de las ocho capas.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Esta es la capa predeterminada para escribir.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navegación

Mantén pulsada la **barra espaciadora (Space)** con el pulgar derecho.

![Navegación](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Símbolos

Mantén pulsado **Retroceso (Backspace)** con el pulgar izquierdo.

![Símbolos](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Ajustes

Mantén pulsados **Retroceso (Backspace)** con el pulgar izquierdo y la **barra espaciadora (Space)** con el derecho al mismo tiempo.

![Ajustes](../keymap/adjust.svg)

GUI corresponde a la tecla Windows en Windows y a Comando (⌘) en macOS. BT 1–4 son perfiles Bluetooth. Clear BT borra los emparejamientos guardados.

<a name="reserved-layers"></a>

### 4–7 · Capas personalizadas

Las capas 4–7 se muestran de forma predeterminada. Todas sus teclas son transparentes (`▽`) y remiten a la siguiente capa activa inferior. Asigna las teclas en ZMK Studio o DYA Studio y configura una tecla en una capa existente para activar la capa personalizada.

<a name="layer-4"></a>

#### 4 · Layer 4

Vacía de forma predeterminada.

<a name="layer-5"></a>

#### 5 · Layer 5

Vacía de forma predeterminada.

<a name="layer-6"></a>

#### 6 · Layer 6

Vacía de forma predeterminada.

<a name="layer-7"></a>

#### 7 · Layer 7

Vacía de forma predeterminada.

## Combos

La asignación predeterminada no incluye combinaciones ZMK específicas. Mantén pulsadas a la vez Retroceso con el pulgar izquierdo y Espacio con el derecho para activar la capa condicional Adjust.

## Macros

La asignación predeterminada no incluye macros de ejecución.

## Otras funciones de las teclas

- **Modificadores de la fila de inicio.** Pulsa brevemente para escribir la letra. Mantén la tecla pulsada al pulsar una tecla de la mitad opuesta para usar el modificador indicado abajo.
- **Smart Shift.** Pulsa brevemente cualquiera de las teclas interiores de pulgar para aplicar Mayús a la tecla siguiente. Pulsa Smart Shift mientras Mayús está activa para activar Caps Word.
- **Auto Shift.** Pulsa brevemente para escribir el carácter principal o mantén pulsada la tecla para escribir el carácter indicado abajo. Los signos de los diagramas siguen la distribución estadounidense.
- **Modificadores de un solo uso.** En Symbols, pulsa Sticky Ctrl, Alt, GUI o Ctrl+Alt para aplicarlo a la siguiente tecla.
- Mantén pulsada Mayús y toca Retroceso para enviar Alt + Retroceso (Opción + Retroceso en macOS).

## Código fuente y compilaciones

La asignación predeterminada sigue la distribución original de Forager publicada por carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

La asignación de teclas y la disposición física están en [`boards/shields/forager`](../../boards/shields/forager). La matriz de compilación está en [`build.yaml`](../../build.yaml). Sube los cambios para activar GitHub Actions o inicia una compilación manualmente con Run workflow. El teclado usa el indicador de estado LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

En la rama Super, el shield `super_nrf52840_s140_v6` selecciona para las tres compilaciones la región de aplicación desde `0x26000` hasta `0xAD000`, sin incluir la dirección final. Para usar el módulo desde otra configuración de ZMK, define la revisión de west como `super-nrf52840` y reutiliza la placa, los shields y el snippet de Studio de la matriz.
