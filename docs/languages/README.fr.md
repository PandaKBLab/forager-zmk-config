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

Si Studio n’affiche encore que quatre couches après le flashage, sélectionnez **Add Layer** jusqu’à ce que les huit couches soient visibles, puis enregistrez. Vos affectations actuelles sont conservées.

Pour restaurer la disposition d’usine, sélectionnez **Restore Stock Settings** dans ZMK Studio. Vos affectations personnalisées seront réinitialisées.

## Disposition par défaut

### Prise en main rapide

| Action | Comment faire |
| --- | --- |
| Déplacer le curseur | Maintenez **Espace (Space)** avec le pouce droit et utilisez les flèches de la moitié droite. |
| Saisir des chiffres ou des symboles | Maintenez **Retour arrière (Backspace)** avec le pouce gauche, puis utilisez la couche Symboles. |
| Changer d’appareil Bluetooth | Maintenez **Retour arrière + Espace** ensemble, puis appuyez sur **BT 1–4** sur la rangée du haut de la moitié gauche. |

Les deux versions affichent les huit couches par défaut. Les couches 0 à 3 suivent la disposition originale du Forager, avec Colemak-DH comme couche de base.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Le centre d’une touche indique l’action d’un appui bref. Le petit texte dessous indique l’action d’un appui prolongé. `▽` transmet l’appui à la prochaine couche active en dessous. Les touches à maintenir sont en bleu.

[Explorer la disposition interactive](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Les onglets de la vue interactive permettent d’ouvrir chacune des huit couches.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

Cette couche est active par défaut pour la saisie.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation

Maintenez **Espace (Space)** avec le pouce droit.

![Navigation](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symboles

Maintenez **Retour arrière (Backspace)** avec le pouce gauche.

![Symboles](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Réglages

Maintenez **Retour arrière (Backspace)** à gauche et **Espace (Space)** à droite en même temps.

![Réglages](../keymap/adjust.svg)

GUI correspond à la touche Windows sous Windows et à Commande (⌘) sous macOS. BT 1–4 désignent les profils Bluetooth. Clear BT efface les associations enregistrées.

<a name="reserved-layers"></a>

### 4–7 · Couches personnalisées

Les couches 4 à 7 sont visibles par défaut. Toutes leurs touches sont transparentes (`▽`) et transmettent l’appui à la prochaine couche active en dessous. Attribuez les touches dans ZMK Studio ou DYA Studio, puis configurez une touche d’une couche existante pour activer la couche personnalisée.

<a name="layer-4"></a>

#### 4 · Layer 4

Vide par défaut.

<a name="layer-5"></a>

#### 5 · Layer 5

Vide par défaut.

<a name="layer-6"></a>

#### 6 · Layer 6

Vide par défaut.

<a name="layer-7"></a>

#### 7 · Layer 7

Vide par défaut.

## Combos

La disposition par défaut ne comporte aucune combinaison ZMK dédiée. Maintenez ensemble Retour arrière du pouce gauche et Espace du pouce droit pour activer la couche conditionnelle Adjust.

## Macros

La disposition par défaut ne comporte aucune macro d’exécution.

## Autres fonctions des touches

- **Modificateurs de la rangée de repos.** Appuyez brièvement pour saisir la lettre. Maintenez la touche en appuyant sur une touche de la moitié opposée pour utiliser le modificateur indiqué en bas.
- **Smart Shift.** Appuyez brièvement sur l’une des touches intérieures des pouces pour appliquer Maj à la touche suivante. Appuyez sur Smart Shift avec Maj déjà active pour activer Caps Word.
- **Auto Shift.** Appuyez brièvement pour le caractère principal, ou maintenez pour le caractère indiqué en bas. La ponctuation des schémas suit la disposition américaine.
- **Modificateurs à usage unique.** Dans Symbols, appuyez brièvement sur Sticky Ctrl, Alt, GUI ou Ctrl+Alt pour l’appliquer à la touche suivante.
- Maintenez Maj et appuyez brièvement sur Retour arrière pour envoyer Alt + Retour arrière (Option + Retour arrière sous macOS).

## Code source et builds

La disposition par défaut suit la disposition Forager d’origine publiée par carrefinho. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

La disposition des touches et leur implantation physique se trouvent dans [`boards/shields/forager`](../../boards/shields/forager). La matrice de build se trouve dans [`build.yaml`](../../build.yaml). Poussez vos modifications pour déclencher GitHub Actions ou lancez une compilation manuellement via Run workflow. Le clavier utilise l’indicateur d’état à LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Dans la branche Super, le shield `super_nrf52840_s140_v6` fixe pour les trois builds la zone d’application de `0x26000` inclus à `0xAD000` exclu. Pour utiliser le module dans une configuration ZMK distincte, sélectionnez la révision west `super-nrf52840` et reprenez la carte, les shields et le snippet Studio de la matrice de compilation.
