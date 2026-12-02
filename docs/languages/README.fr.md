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

Les affectations enregistrées précédemment dans Studio peuvent rester prioritaires après le flashage. Sélectionnez **Restore Stock Settings** dans ZMK Studio pour utiliser la nouvelle disposition par défaut. Cette action efface les affectations personnalisées.

Si le pointeur ne répond plus après la mise à jour Bluetooth, supprimez le Forager des appareils Bluetooth de l’ordinateur et associez-le à nouveau.

## Disposition par défaut

### Prise en main rapide

| Action | Touches à utiliser |
| --- | --- |
| Échap | Appuyez brièvement sur la touche intérieure du pouce gauche. |
| Tab | Appuyez sur **U + I** simultanément sur Base. |
| Supprimer vers l’avant | Appuyez brièvement sur **X + C + V** simultanément sur Base. |
| Déplacer le curseur | Maintenez **Backspace** et utilisez les flèches sur la moitié droite. |
| Saisir des chiffres ou symboles | Maintenez **Space** pour accéder à Numbers + Symbols. |
| Changer de profil Bluetooth | Maintenez **M + , + .** sur Base. Appuyez sur **J**, **K** ou **L** à droite pour choisir le profil **1**, **2** ou **3**. |

Les deux versions affichent huit couches. Les six premières reprennent la disposition QWERTY du schéma PandaKB Forager. Les couches 6 et 7 sont libres.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

Le centre d’une touche indique l’action d’un appui bref. Le petit texte dessous indique l’action d’un appui prolongé. `▽` transmet l’appui à la prochaine couche active en dessous. Les touches à maintenir sont en bleu.

[Explorer la disposition interactive](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
Les onglets de la vue interactive permettent d’ouvrir chacune des huit couches.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

Couche utilisée par défaut pour la frappe.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

Maintenez **Backspace**, sous le pouce gauche à l’extérieur.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

Maintenez **Space**, sous le pouce droit à l’extérieur.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Maintenez **M + , + .** sur Base. Les positions **J**, **K** et **L** à droite sélectionnent les profils Bluetooth 1 à 3.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Maintenez **X + C + V** sur Base. La moitié droite contrôle le pointeur, le défilement, le volume et les médias.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Cette couche regroupe les fonctions Bluetooth et le chargeur de démarrage. Dans Studio, affectez une touche qui active **System** tant qu’elle est maintenue.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · Couches personnalisées

Les touches des couches 6 et 7 sont transparentes (`▽`). Attribuez-leur des fonctions dans Studio et configurez une touche d’accès sur une couche existante.

<a name="layer-6"></a>

#### 6 · Layer 6

Vide par défaut.

<a name="layer-7"></a>

#### 7 · Layer 7

Vide par défaut.

## Combos

Appuyez simultanément sur les touches physiques indiquées sur la couche voulue. Les lettres désignent leurs positions sur Base.

![Combos](../keymap/combos.svg)

| Couche | Touches | Action |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **Appui bref** Delete · **Maintenir** Media + Mouse |
| Base | M + , + . | **Appui bref** GUI + Space · **Maintenir** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Maj + GUI + Espace |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | Insérer deux barres verticales et placer le curseur entre elles |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Toutes | X + C | Copier (GUI + C) |
| Toutes | C + V | Coller (GUI + V) |
| Toutes | S + D + F | Enregistrer (GUI + S) |

GUI correspond à Commande (⌘) sous macOS et à la touche Windows sous Windows. Les noms des raccourcis décrivent leur action habituelle sous macOS.

## Macros

Les combos correspondants déclenchent ces macros intégrées. DYA Studio permet de modifier les affectations ordinaires. Les tableaux décrivent les macros et combos fournis.

| Couche | Touches | Action |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · Insérer deux barres verticales et placer le curseur entre elles |

## Autres fonctions des touches

- **Modificateurs de la rangée de repos.** Appuyez brièvement pour saisir le caractère. Maintenez la touche en utilisant l’autre moitié pour appliquer le modificateur indiqué.
- **Touches des pouces.** Les deux touches intérieures donnent Échap et Entrée en appui bref, Ctrl + Alt + Maj + GUI et Ctrl + Alt + Maj en appui prolongé.
- **Auto Shift.** Sur un clavier en disposition US, maintenez `/` sur Base pour obtenir `?`.

## Code source et builds

La disposition par défaut suit l’ancien schéma Forager de PandaKB. [Ancien schéma des touches Forager](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

La disposition des touches et leur implantation physique se trouvent dans [`boards/shields/forager`](../../boards/shields/forager). La matrice de build se trouve dans [`build.yaml`](../../build.yaml). Poussez vos modifications pour déclencher GitHub Actions ou lancez une compilation manuellement via Run workflow. Le clavier utilise l’indicateur d’état à LED RGB de [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget).

Dans la branche Super, le shield `super_nrf52840_s140_v6` fixe pour les trois builds la zone d’application de `0x26000` inclus à `0xAD000` exclu. Pour utiliser le module dans une configuration ZMK distincte, sélectionnez la révision west `super-nrf52840` et reprenez la carte, les shields et le snippet Studio de la matrice de compilation.
