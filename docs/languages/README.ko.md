# PandaKB Forager

[English](../../README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · **한국어** · [Italiano](README.it.md) · [Русский](README.ru.md) · [Polski](README.pl.md)

[Forager 34키 분할 키보드](https://github.com/carrefinho/forager)용 ZMK 펌웨어입니다. 왼쪽 유닛이 컴퓨터에 연결되고 오른쪽 유닛은 왼쪽 유닛과 무선으로 통신합니다.

[기본 키맵과 빠른 시작](#기본-키맵)

## 펌웨어 선택

컨트롤러를 확인하려면 RESET 버튼을 빠르게 두 번 누른 뒤 부트 드라이브에서 `INFO_UF2.TXT`를 엽니다.

| 컨트롤러 및 부트로더 | 브랜치 | 왼쪽 유닛 | 오른쪽 유닛 |
| --- | --- | --- | --- |
| 정품 Seeed Studio XIAO nRF52840, S140 7.3.0 | [main](https://github.com/PandaKBLab/forager-zmk-config/tree/main) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Amain) | `forager-left-xiao.uf2` | `forager-right-xiao.uf2` |
| XIAO 핀 배열의 NoLogo Super nRF52840, `NICENANO` 부트 드라이브, S140 6.1.1 | [super-nrf52840](https://github.com/PandaKBLab/forager-zmk-config/tree/super-nrf52840) · [Actions](https://github.com/PandaKBLab/forager-zmk-config/actions/workflows/build.yml?query=branch%3Asuper-nrf52840) | `forager-left-super-nrf52840.uf2` | `forager-right-super-nrf52840.uf2` |

지원되는 Super 보드의 Board-ID는 `nRF52840-nicenano`입니다. 실제 핀 배열도 XIAO와 일치해야 합니다.

## 양쪽 유닛에 펌웨어 설치

![빨간색 화살표가 각 USB-C 포트 옆의 RESET 버튼을 가리킵니다](../images/forager-reset.svg)

1. 해당 브랜치에서 성공한 GitHub Actions 빌드를 엽니다. `firmware` 아티팩트를 다운로드하고 ZIP을 압축 해제합니다.
2. USB 데이터 케이블로 왼쪽 유닛을 연결하고 USB-C 포트 옆의 RESET을 빠르게 두 번 누릅니다. 그림의 빨간색 화살표가 RESET 버튼을 가리킵니다.
3. 왼쪽 유닛에 맞는 `.uf2` 파일을 부트 드라이브에 복사하고 재시작을 기다립니다. 오른쪽 유닛도 해당 오른쪽 `.uf2` 파일을 사용하여 같은 방식으로 설치합니다.
4. 컴퓨터에 왼쪽 유닛을 연결하여 양쪽 키가 모두 입력되는지 확인합니다.

별도의 `settings-reset-*.uf2` 파일은 복구용입니다. Bluetooth 페어링을 포함한 저장 설정을 지웁니다. 이후 각 유닛에 맞는 키보드 펌웨어를 다시 설치합니다.

양쪽 유닛의 페어링을 복구하려면 양쪽 설정을 지운 뒤 일반 펌웨어를 다시 설치합니다. ZMK 공식 초기화 절차를 따르세요. [ZMK](https://zmk.dev/docs/troubleshooting/connection-issues).

## 키맵 편집

USB 데이터 케이블로 왼쪽 유닛을 연결합니다. 지원되는 브라우저에서 [ZMK Studio](https://zmk.studio/) 또는 [DYA Studio](https://studio.dya.cormoran.works/)를 연 뒤 키보드의 USB 직렬 포트를 선택하고 변경 사항을 저장합니다. 두 편집기 모두 USB를 통해 ZMK Studio 키맵 프로토콜을 사용합니다. 별도의 잠금 해제 조작 없이 편집할 수 있습니다. 브라우저에서 USB로 연결하려면 Chrome 또는 Edge를 사용하세요.

펌웨어를 설치한 뒤에도 Studio에 레이어가 4개만 표시되면 **Add Layer(레이어 추가)**를 눌러 8개를 표시한 뒤 저장하세요. 기존 키 지정은 유지됩니다.

펌웨어 설치 후에도 이전 Studio에서 저장한 할당이 우선할 수 있습니다. 새로운 기본 키맵을 사용하려면 ZMK Studio에서 **Restore Stock Settings**를 선택하세요. 사용자 지정 키 할당이 지워집니다.

업데이트 후 Bluetooth에서 포인터가 움직이지 않으면 컴퓨터의 Bluetooth 설정에서 Forager를 제거하고 다시 페어링하세요.

## 기본 키맵

### 빠른 시작

| 작업 | 누르는 방법 |
| --- | --- |
| Esc | 왼쪽 안쪽 엄지 키를 짧게 누릅니다. |
| Tab | Base에서 **U + I**를 함께 누릅니다. |
| 앞으로 삭제 | Base에서 **X + C + V**를 함께 짧게 누릅니다. |
| 커서 이동 | **Backspace**를 누른 상태로 오른쪽 방향키를 사용합니다. |
| 숫자나 기호 입력 | **Space**를 눌러 Numbers + Symbols를 사용합니다. |
| Bluetooth 프로필 전환 | Base에서 **M + , + .**를 누른 상태로 오른쪽 홈 행의 **J**, **K**, **L**로 프로필 **1**, **2**, **3**을 선택합니다. |

두 빌드 모두 8개 레이어를 표시합니다. 처음 6개는 PandaKB Forager 그림의 QWERTY 키맵이며, 6번과 7번은 비어 있습니다.

[0 · Base](#layer-0) · [1 · Arrows + Braces](#layer-1) · [2 · Numbers + Symbols](#layer-2) · [3 · Functions + BT](#layer-3) · [4 · Media + Mouse](#layer-4) · [5 · System](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

키 가운데는 짧게 누를 때, 아래의 작은 글자는 길게 누를 때의 동작을 나타냅니다. `▽`는 바로 아래의 활성 레이어로 입력을 전달합니다. 파란색은 계속 누를 키를 나타냅니다.

[인터랙티브 키맵 보기](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
대화형 뷰어의 탭에서 8개 레이어 중 원하는 레이어를 열 수 있습니다.

<a name="layer-0"></a>

### 0 · Base (QWERTY)

일반 입력에 사용하는 기본 레이어입니다.

![Base (QWERTY)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Arrows + Braces

왼쪽 바깥쪽 엄지 키 **Backspace**를 길게 누릅니다.

![Arrows + Braces](../keymap/arrows.svg)

<a name="layer-2"></a>

### 2 · Numbers + Symbols

오른쪽 바깥쪽 엄지 키 **Space**를 길게 누릅니다.

![Numbers + Symbols](../keymap/numbers.svg)

<a name="layer-3"></a>

### 3 · Functions + BT

Base에서 **M + , + .**를 길게 누릅니다. 오른쪽 **J**, **K**, **L** 위치에서 Bluetooth 프로필 1–3을 선택합니다.

![Functions + BT](../keymap/functions.svg)

<a name="layer-4"></a>

### 4 · Media + Mouse

Base에서 **X + C + V**를 길게 누릅니다. 오른쪽에서 포인터, 스크롤, 음량, 미디어를 조작합니다.

![Media + Mouse](../keymap/media.svg)

<a name="layer-5"></a>

### 5 · System

Bluetooth 관리 및 부트로더 기능이 있습니다. Studio에서 키를 길게 눌렀을 때 **System**을 여는 동작을 지정하세요.

![System](../keymap/system.svg)

<a name="reserved-layers"></a>

### 6–7 · 사용자 지정 레이어

6번과 7번의 키는 투과(`▽`)됩니다. Studio에서 키를 지정하고 기존 레이어에서 이 레이어를 여는 키를 설정하세요.

<a name="layer-6"></a>

#### 6 · Layer 6

기본적으로 비어 있습니다.

<a name="layer-7"></a>

#### 7 · Layer 7

기본적으로 비어 있습니다.

## Combos

지정된 레이어에서 키를 함께 누릅니다. 표의 문자는 Base에서의 위치를 나타냅니다.

![Combos](../keymap/combos.svg)

| 레이어 | 키 | 동작 |
| --- | --- | --- |
| Base | U + I | Tab |
| Base | X + C + V | **짧게** Delete · **길게** Media + Mouse |
| Base | M + , + . | **짧게** GUI + Space · **길게** Functions + BT |
| Base | W + E + R | Caps Word |
| Base | J + K + L | Ctrl + Alt + Shift + GUI + Space |
| Arrows + Braces | U + I | `)` |
| Arrows + Braces | I + O | `}` |
| Arrows + Braces | Y + U | `]` |
| Arrows + Braces | N + M | 세로줄 두 개를 입력하고 그 사이로 커서 이동 |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| 모두 | X + C | 복사 (GUI + C) |
| 모두 | C + V | 붙여넣기 (GUI + V) |
| 모두 | S + D + F | 저장 (GUI + S) |

GUI는 macOS에서 Command(⌘), Windows에서 Windows 키입니다. 단축키 이름은 macOS에서의 일반 동작을 뜻합니다.

## Macros

해당 조합으로 내장 매크로를 실행합니다. DYA Studio에서는 일반 키 할당을 편집합니다. 내장 조합과 매크로는 표를 참조하세요.

| 레이어 | 키 | 동작 |
| --- | --- | --- |
| Numbers + Symbols | W + E | `->` |
| Numbers + Symbols | E + R | `=>` |
| Arrows + Braces | N + M | &#124;&#124; · 세로줄 두 개를 입력하고 그 사이로 커서 이동 |

## 기타 키 동작

- **홈 행 수정 키.** 짧게 눌러 문자를 입력하고 반대쪽 키와 함께 길게 눌러 표시된 수정 키를 사용합니다.
- **엄지 키.** 왼쪽과 오른쪽 안쪽 키를 짧게 누르면 Esc와 Enter를 입력합니다. 길게 누르면 각각 Ctrl + Alt + Shift + GUI와 Ctrl + Alt + Shift가 적용됩니다.
- **Auto Shift.** 미국 키보드 배열에서는 Base의 `/`를 길게 누르면 `?`가 입력됩니다.

## 소스 및 빌드

기본 키맵은 이전 PandaKB Forager 배열을 따릅니다. [이전 Forager 키맵 그림](https://github.com/PandaKBLab/zmk-for-forager/blob/37d9fade59f98c8341ed2b3def4bc825a9b61905/keymap-drawer/forager.svg)

키맵과 물리 배열은 [`boards/shields/forager`](../../boards/shields/forager)에 있고 빌드 매트릭스는 [`build.yaml`](../../build.yaml)에 있습니다. 변경을 푸시하면 GitHub Actions가 실행되며 **Run workflow**에서 수동 빌드도 시작할 수 있습니다. 이 펌웨어는 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget)의 RGB LED 상태 위젯을 사용합니다.

Super 브랜치에서는 `super_nrf52840_s140_v6` 실드가 세 가지 빌드 모두에 `0x26000` 이상 `0xAD000` 미만의 앱 영역을 지정합니다. 별도 ZMK 구성에서 이 모듈을 사용하려면 west 리비전을 `super-nrf52840`으로 설정하고 빌드 매트릭스의 보드, 실드, Studio 스니펫을 사용합니다.
