# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · **Français** · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

Micrologiciel ZMK pour le [clavier scindé Forager à 34 touches](https://github.com/carrefinho/forager). La moitié gauche joue le rôle central et se connecte à l’ordinateur. La moitié droite communique sans fil avec la gauche.

[Disposition par défaut et prise en main](#disposition-par-défaut)

## Choisir le micrologiciel

Si vous n’êtes pas sûr du contrôleur installé, appuyez deux fois rapidement sur son bouton RESET et ouvrez `INFO_UF2.TXT` sur le lecteur de démarrage.

| Contrôleur et chargeur d’amorçage | Branche | Moitié gauche | Moitié droite |
| --- | --- | --- | --- |
| Seeed Studio XIAO nRF52840 d’origine, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| NoLogo Super nRF52840 avec brochage XIAO, lecteur de démarrage `NICENANO`, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

Le contrôleur Super pris en charge indique `nRF52840-nicenano` comme Board-ID. Vérifiez aussi que le brochage physique correspond au XIAO.

## Flasher les deux moitiés

![Les flèches rouges pointent vers les boutons RESET situés à côté de chaque port USB-C](../images/forager-reset.svg)

1. Ouvrez un build GitHub Actions réussi pour votre branche. Téléchargez l’artefact `firmware` et décompressez le fichier ZIP.
2. Connectez la moitié gauche avec un câble USB de données. Appuyez deux fois de suite rapidement sur le bouton RESET à côté du port USB-C. Les flèches rouges dans l’illustration indiquent les boutons RESET.
3. Copiez le fichier `.uf2` correspondant à la moitié gauche sur le lecteur de démarrage et attendez le redémarrage du clavier. Répétez l’opération pour la moitié droite avec le fichier `.uf2` qui lui correspond.
4. Reconnectez la moitié gauche à l’ordinateur et testez la saisie sur les deux moitiés.

Utilisez l’image distincte `settings-reset-*.uf2` uniquement pour la récupération. Elle efface les réglages enregistrés, y compris les associations Bluetooth. Flashez ensuite de nouveau l’image du clavier correspondante.

Pour rétablir l’appairage entre les deux moitiés, effacez les réglages des deux côtés avant de réinstaller le micrologiciel normal. Suivez la procédure officielle de ZMK. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## Modifier les affectations des touches

Connectez la moitié gauche avec un câble USB de données. Ouvrez [ZMK Studio](https://zmk.studio/) ou [DYA Studio](https://studio.dya.cormoran.works/) dans un navigateur compatible, sélectionnez le port série USB du clavier et enregistrez vos modifications. Les deux éditeurs utilisent le protocole de configuration des touches de ZMK Studio sur USB. Vous pouvez modifier les touches immédiatement sans geste de déverrouillage. Utilisez Chrome ou Edge pour la connexion USB dans le navigateur.

Si la disposition enregistrée est toujours active après le flashage, choisissez **Restore Stock Settings** dans ZMK Studio pour restaurer la disposition par défaut.

## Disposition par défaut

### Prise en main rapide

| Action | Comment faire |
| --- | --- |
| Déplacer le curseur | Maintenez **Espace (Space)** avec le pouce droit et utilisez les flèches de la moitié droite. |
| Saisir des chiffres ou des symboles | Maintenez **Retour arrière (Backspace)** avec le pouce gauche, puis utilisez la couche Symboles. |
| Changer d’appareil Bluetooth | Maintenez **Retour arrière + Espace** ensemble, puis appuyez sur **BT 1–4** sur la rangée du haut de la moitié gauche. |

L’inscription au centre correspond à un appui bref et la petite inscription en bas à un appui prolongé. `▽` sur une image et `—` dans un tableau indiquent que la touche reprend la fonction de la prochaine couche active en dessous. Les touches bleues indiquent celles à maintenir pour accéder à la couche.

[Explorer la disposition interactive](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

Les deux versions comportent quatre couches. Les tableaux présentent les touches de gauche à droite, dans le sens de la frappe.

### 0 · Base (QWERTY)

Cette couche est active par défaut pour la saisie.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>Voir les positions des touches en texte</summary>

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Centrale | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Basse | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Pouces | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation

Maintenez **Espace (Space)** avec le pouce droit.

![Navigation](../keymap/navigation.svg)

<details>
<summary>Voir les positions des touches en texte</summary>

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Centrale | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Basse | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Pouces | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symboles

Maintenez **Retour arrière (Backspace)** avec le pouce gauche.

![Symboles](../keymap/symbols.svg)

<details>
<summary>Voir les positions des touches en texte</summary>

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Centrale | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Basse | — — — — — | — — — — <kbd>Enter</kbd> |
| Pouces | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Réglages

Maintenez **Retour arrière (Backspace)** à gauche et **Espace (Space)** à droite en même temps.

![Réglages](../keymap/adjust.svg)

<details>
<summary>Voir les positions des touches en texte</summary>

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Centrale | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Basse | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Pouces | — — | — — |

</details>

GUI correspond à la touche Windows sous Windows et à Commande (⌘) sous macOS. BT 1–4 désignent les profils Bluetooth. Clear BT efface les associations enregistrées.

## Touches des pouces et raccourcis

- Maintenez Maj et appuyez brièvement sur Retour arrière pour envoyer Alt + Retour arrière (Option + Retour arrière sous macOS).
- Dans Symboles, appuyez brièvement sur une touche à deux caractères pour saisir le premier, ou maintenez-la pour saisir le caractère avec Maj. Les modificateurs à usage unique s’appliquent à la touche suivante. Les paires de caractères correspondent à la disposition américaine.
- Adjust reste active tant que Navigation et Symbols sont actives en même temps.

## Code source et builds

La disposition des touches et leur implantation physique se trouvent dans [`boards/shields/forager`](../../boards/shields/forager). La matrice de build se trouve dans [`build.yaml`](../../build.yaml). Poussez vos modifications pour déclencher GitHub Actions ou lancez une compilation manuellement via Run workflow. Le clavier utilise l’indicateur d’état à LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Dans la branche Super, le shield `super_nrf52840_s140_v6` fixe pour les trois builds la zone d’application de `0x26000` inclus à `0xAD000` exclu. Pour utiliser le module dans une configuration ZMK distincte, sélectionnez la révision west `super-nrf52840` et reprenez la carte, les shields et le snippet Studio de la matrice de compilation.
