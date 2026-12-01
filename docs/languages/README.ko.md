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

출고 시 키맵으로 복원하려면 ZMK Studio에서 **Restore Stock Settings**를 선택하세요. 사용자 지정 키 설정이 초기화됩니다.

## 기본 키맵

### 빠른 시작

| 하려는 작업 | 방법 |
| --- | --- |
| 커서 이동 | 오른쪽 엄지의 **Space**를 누른 채 오른쪽 절반의 방향키를 누릅니다. |
| 숫자와 기호 입력 | 왼쪽 엄지의 **Backspace**를 누른 채 Symbols 레이어에서 원하는 키를 누릅니다. |
| Bluetooth 기기 전환 | 왼쪽 엄지의 **Backspace**와 오른쪽 엄지의 **Space**를 동시에 누른 채, 왼쪽 절반의 맨 윗줄에서 **BT 1–4** 중 하나를 누릅니다. |

두 빌드 모두 기본적으로 8개 레이어를 모두 표시합니다. 0–3번은 기존 Forager의 기본 키맵을 따르며, 기본 배열은 Colemak-DH입니다.

[0 · Base](#layer-0) · [1 · Navigation](#layer-1) · [2 · Symbols](#layer-2) · [3 · Adjust](#layer-3) · [4 · Layer 4](#layer-4) · [5 · Layer 5](#layer-5) · [6 · Layer 6](#layer-6) · [7 · Layer 7](#layer-7) · [Combos](#combos) · [Macros](#macros)

키 가운데는 짧게 누를 때, 아래의 작은 글자는 길게 누를 때의 동작을 나타냅니다. `▽`는 바로 아래의 활성 레이어로 입력을 전달합니다. 파란색은 계속 누를 키를 나타냅니다.

[인터랙티브 키맵 보기](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)
대화형 뷰어의 탭에서 8개 레이어 중 원하는 레이어를 열 수 있습니다.

<a name="layer-0"></a>

### 0 · Base (Colemak-DH)

일반 타이핑에 쓰는 기본 레이어입니다.

![Base (Colemak-DH)](../keymap/base.svg)

<a name="layer-1"></a>

### 1 · Navigation (탐색)

오른쪽 엄지의 **Space**를 누르고 있는 동안 사용할 수 있습니다.

![Navigation (탐색)](../keymap/navigation.svg)

<a name="layer-2"></a>

### 2 · Symbols (기호)

왼쪽 엄지의 **Backspace**를 누르고 있는 동안 사용할 수 있습니다.

![Symbols (기호)](../keymap/symbols.svg)

<a name="layer-3"></a>

### 3 · Adjust (설정)

왼쪽 엄지의 **Backspace**와 오른쪽 엄지의 **Space**를 동시에 누르고 있는 동안 사용할 수 있습니다.

![Adjust (설정)](../keymap/adjust.svg)

GUI는 Windows의 Windows 키, macOS의 Command(⌘) 키입니다. BT 1~4는 Bluetooth 프로필입니다. Clear BT는 저장된 페어링을 지웁니다.

<a name="reserved-layers"></a>

### 4–7 · 사용자 지정 레이어

4–7번 레이어는 기본적으로 표시됩니다. 모든 키가 투명(`▽`)으로 설정되어 입력을 바로 아래의 활성 레이어로 전달합니다. ZMK Studio 또는 DYA Studio에서 키를 지정한 다음, 기존 레이어의 키 하나를 사용자 지정 레이어를 활성화하도록 설정하세요.

<a name="layer-4"></a>

#### 4 · Layer 4

기본값은 비어 있습니다.

<a name="layer-5"></a>

#### 5 · Layer 5

기본값은 비어 있습니다.

<a name="layer-6"></a>

#### 6 · Layer 6

기본값은 비어 있습니다.

<a name="layer-7"></a>

#### 7 · Layer 7

기본값은 비어 있습니다.

## Combos

기본 키맵에는 별도의 ZMK 콤보가 없습니다. 왼손 엄지의 Backspace와 오른손 엄지의 Space를 함께 누르고 있으면 Adjust 조건부 레이어가 활성화됩니다.

## Macros

기본 키맵에는 런타임 매크로가 없습니다.

## 기타 키 동작

- **홈 행 보조 키.** 짧게 누르면 문자가 입력됩니다. 반대편 키를 함께 누르면 아래에 표시된 보조 키가 적용됩니다.
- **Smart Shift.** 안쪽 엄지 키 중 하나를 짧게 누르면 다음 키에 Shift를 적용합니다. Shift가 활성화된 상태에서 Smart Shift를 누르면 Caps Word가 켜집니다.
- **Auto Shift.** 짧게 누르면 기본 문자를 입력하고, 길게 누르면 아래의 문자를 입력합니다. 그림의 문장 부호는 미국식 배열을 따릅니다.
- **한 번만 적용되는 보조 키.** Symbols에서 Sticky Ctrl, Alt, GUI 또는 Ctrl+Alt를 짧게 누르면 다음 키에 적용됩니다.
- Shift를 누른 채 Backspace를 짧게 누르면 Alt + Backspace(macOS에서는 Option + Backspace)가 입력됩니다.

## 소스 및 빌드

기본 키맵은 carrefinho가 공개한 Forager의 원본 배열을 따릅니다. [Forager ZMK keymap](https://github.com/carrefinho/forager-zmk-module/blob/3cafe6b7b26d7b538949e138fc00a148def4b2ed/boards/shields/forager/forager.keymap)

키맵과 물리 배열은 [`boards/shields/forager`](../../boards/shields/forager)에 있고 빌드 매트릭스는 [`build.yaml`](../../build.yaml)에 있습니다. 변경을 푸시하면 GitHub Actions가 실행되며 **Run workflow**에서 수동 빌드도 시작할 수 있습니다. 이 펌웨어는 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget)의 RGB LED 상태 위젯을 사용합니다.

Super 브랜치에서는 `super_nrf52840_s140_v6` 실드가 세 가지 빌드 모두에 `0x26000` 이상 `0xAD000` 미만의 앱 영역을 지정합니다. 별도 ZMK 구성에서 이 모듈을 사용하려면 west 리비전을 `super-nrf52840`으로 설정하고 빌드 매트릭스의 보드, 실드, Studio 스니펫을 사용합니다.
