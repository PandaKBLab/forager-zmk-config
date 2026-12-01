# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · **Français** · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

Micrologiciel ZMK pour le [clavier scindé Forager à 34 touches](https://github.com/carrefinho/forager). La moitié gauche joue le rôle central et se connecte à l’ordinateur. La moitié droite communique sans fil avec la gauche.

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

Les deux versions comportent quatre couches. Les tableaux présentent les touches de gauche à droite, dans le sens de la frappe. `—` signifie que le micrologiciel utilise la couche active inférieure suivante.

### 0 · Base (QWERTY)

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| Centrale | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| Basse | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| Pouces | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

### 1 · Navigation

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| Centrale | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| Basse | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| Pouces | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

### 2 · Symboles

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| Centrale | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| Basse | — — — — — | — — — — <kbd>Enter</kbd> |
| Pouces | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

### 3 · Réglages

| Rangée | Moitié gauche | Moitié droite |
| --- | --- | --- |
| Haute | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| Centrale | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| Basse | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| Pouces | — — | — — |

GUI correspond à la touche Windows sous Windows et à Commande (⌘) sous macOS. BT 1–4 désignent les profils Bluetooth. Clear BT efface les associations enregistrées.

## Touches des pouces et raccourcis

- Appuyez brièvement sur la touche Retour arrière du pouce gauche pour envoyer Retour arrière. Maintenez-la pour activer la couche Symboles.
- Appuyez brièvement sur la touche Espace du pouce droit pour saisir un espace. Maintenez-la pour activer la couche Navigation.
- Maintenez Retour arrière et Espace ensemble pour activer Réglages. La rangée supérieure gauche permet de sélectionner les profils Bluetooth 1 à 4 ou d’effacer toutes les associations avec des appareils hôtes.
- Maintenez Maj et appuyez brièvement sur Retour arrière pour envoyer Alt + Retour arrière (Option + Retour arrière sous macOS).
- Dans Symboles, appuyez brièvement sur une touche à deux caractères pour saisir le premier, ou maintenez-la pour saisir le caractère avec Maj. Les modificateurs à usage unique s’appliquent à la touche suivante. Les paires de caractères correspondent à la disposition américaine.
- La disposition par défaut ne contient aucune combinaison positionnelle ZMK. Le raccourci Réglages s’active en maintenant les deux touches de couche.

## Code source et builds

La disposition des touches et leur implantation physique se trouvent dans [`boards/shields/forager`](../../boards/shields/forager). La matrice de build se trouve dans [`build.yaml`](../../build.yaml). Poussez vos modifications pour déclencher GitHub Actions ou lancez une compilation manuellement via Run workflow. Le clavier utilise l’indicateur d’état à LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Dans la branche Super, le shield `super_nrf52840_s140_v6` fixe pour les trois builds la zone d’application de `0x26000` inclus à `0xAD000` exclu. Pour utiliser le module dans une configuration ZMK distincte, sélectionnez la révision west `super-nrf52840` et reprenez la carte, les shields et le snippet Studio de la matrice de compilation.
