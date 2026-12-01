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

Si la distribución guardada sigue apareciendo tras instalar el firmware, selecciona **Restore Stock Settings** en ZMK Studio para recuperar la distribución predeterminada.

## Asignación de teclas predeterminada

### Inicio rápido

| Qué quieres hacer | Cómo hacerlo |
| --- | --- |
| Mover el cursor | Mantén pulsada la **barra espaciadora (Space)** con el pulgar derecho y usa las flechas de la mitad derecha. |
| Escribir números o símbolos | Mantén pulsado **Retroceso (Backspace)** con el pulgar izquierdo y usa la capa de símbolos. |
| Cambiar de dispositivo Bluetooth | Mantén pulsados **Retroceso y la barra espaciadora** a la vez y después pulsa **BT 1–4** en la fila superior de la mitad izquierda. |

La etiqueta central indica la pulsación breve y la etiqueta pequeña inferior indica la pulsación prolongada. `▽` en la imagen y `—` en la tabla indican que se usa la función de la siguiente capa activa por debajo. Las teclas azules indican cuáles debes mantener pulsadas para activar la capa.

[Explorar la asignación interactiva](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Ambas versiones tienen cuatro capas. Las tablas muestran las teclas de izquierda a derecha desde la posición de escritura.

### 0 · Base (QWERTY)

Esta es la capa predeterminada para escribir.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>Ver las posiciones de las teclas en texto</summary>

| Fila | Mitad izquierda | Mitad derecha |
| --- | --- | --- |
| Superior | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Central | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Inferior | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Pulgares | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navegación

Mantén pulsada la **barra espaciadora (Space)** con el pulgar derecho.

![Navegación](../keymap/navigation.svg)

<details>
<summary>Ver las posiciones de las teclas en texto</summary>

| Fila | Mitad izquierda | Mitad derecha |
| --- | --- | --- |
| Superior | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Central | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Inferior | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Pulgares | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Símbolos

Mantén pulsado **Retroceso (Backspace)** con el pulgar izquierdo.

![Símbolos](../keymap/symbols.svg)

<details>
<summary>Ver las posiciones de las teclas en texto</summary>

| Fila | Mitad izquierda | Mitad derecha |
| --- | --- | --- |
| Superior | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Central | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Inferior | — — — — — | — — — — <kbd>Enter</kbd> |
| Pulgares | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Ajustes

Mantén pulsados **Retroceso (Backspace)** con el pulgar izquierdo y la **barra espaciadora (Space)** con el derecho al mismo tiempo.

![Ajustes](../keymap/adjust.svg)

<details>
<summary>Ver las posiciones de las teclas en texto</summary>

| Fila | Mitad izquierda | Mitad derecha |
| --- | --- | --- |
| Superior | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Central | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Inferior | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Pulgares | — — | — — |

</details>

GUI corresponde a la tecla Windows en Windows y a Comando (⌘) en macOS. BT 1–4 son perfiles Bluetooth. Clear BT borra los emparejamientos guardados.

## Teclas de pulgar y atajos

- Mantén pulsada Mayús y toca Retroceso para enviar Alt + Retroceso (Opción + Retroceso en macOS).
- En Símbolos, toca una tecla con dos caracteres para escribir el primero o mantenla pulsada para escribir el carácter con Mayús. Los modificadores de un solo uso se aplican a la siguiente tecla. Los pares de caracteres se muestran según la distribución estadounidense.
- Adjust permanece activa mientras Navigation y Symbols estén activas a la vez.

## Código fuente y compilaciones

La asignación de teclas y la disposición física están en [`boards/shields/forager`](../../boards/shields/forager). La matriz de compilación está en [`build.yaml`](../../build.yaml). Sube los cambios para activar GitHub Actions o inicia una compilación manualmente con Run workflow. El teclado usa el indicador de estado LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

En la rama Super, el shield `super_nrf52840_s140_v6` selecciona para las tres compilaciones la región de aplicación desde `0x26000` hasta `0xAD000`, sin incluir la dirección final. Para usar el módulo desde otra configuración de ZMK, define la revisión de west como `super-nrf52840` y reutiliza la placa, los shields y el snippet de Studio de la matriz.
