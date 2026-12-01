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

펌웨어를 설치한 뒤에도 이전에 저장한 키맵이 표시되면 ZMK Studio에서 **Restore Stock Settings**를 선택하여 기본 키맵을 복원합니다.

## 기본 키맵

### 빠른 시작

| 하려는 작업 | 방법 |
| --- | --- |
| 커서 이동 | 오른쪽 엄지의 **Space**를 누른 채 오른쪽 절반의 방향키를 누릅니다. |
| 숫자와 기호 입력 | 왼쪽 엄지의 **Backspace**를 누른 채 Symbols 레이어에서 원하는 키를 누릅니다. |
| Bluetooth 기기 전환 | 왼쪽 엄지의 **Backspace**와 오른쪽 엄지의 **Space**를 동시에 누른 채, 왼쪽 절반의 맨 윗줄에서 **BT 1–4** 중 하나를 누릅니다. |

키 가운데의 표기는 짧게 눌렀을 때, 아래쪽의 작은 표기는 길게 눌렀을 때의 동작입니다. 그림의 `▽`와 표의 `—`는 가장 가까운 아래쪽 활성 레이어의 동작을 사용한다는 뜻입니다. 파란색 키는 해당 레이어를 사용하려면 계속 누르고 있어야 하는 키입니다.

[인터랙티브 키맵 보기](https://customkeymap.com/?load=https%3A%2F%2Fraw.githubusercontent.com%2FPandaKBLab%2Fforager-zmk-config%2Fsuper-nrf52840%2Fboards%2Fshields%2Fforager%2Fforager.keymap&view=single&layer=0)

두 빌드 모두 4개 레이어를 사용합니다. 표는 타이핑 방향에서 왼쪽부터 오른쪽으로 읽습니다.

### 0 · Base (QWERTY)

일반 타이핑에 쓰는 기본 레이어입니다.

![Base (QWERTY)](../keymap/base.svg)

<details>
<summary>텍스트로 키 위치 보기</summary>

| 행 | 왼쪽 유닛 | 오른쪽 유닛 |
| --- | --- | --- |
| 위 | <kbd>Q</kbd> <kbd>W</kbd> <kbd>E</kbd> <kbd>R</kbd> <kbd>T</kbd> | <kbd>Y</kbd> <kbd>U</kbd> <kbd>I</kbd> <kbd>O</kbd> <kbd>P</kbd> |
| 홈 | <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> <kbd>F</kbd> <kbd>G</kbd> | <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> <kbd>;</kbd> |
| 아래 | <kbd>Z</kbd> <kbd>X</kbd> <kbd>C</kbd> <kbd>V</kbd> <kbd>B</kbd> | <kbd>N</kbd> <kbd>M</kbd> <kbd>,</kbd> <kbd>.</kbd> <kbd>/</kbd> |
| 엄지 키 | <kbd>Backspace / SYM</kbd> <kbd>Shift</kbd> | <kbd>Shift</kbd> <kbd>Space / NAV</kbd> |

</details>

### 1 · Navigation (탐색)

오른쪽 엄지의 **Space**를 누르고 있는 동안 사용할 수 있습니다.

![Navigation (탐색)](../keymap/navigation.svg)

<details>
<summary>텍스트로 키 위치 보기</summary>

| 행 | 왼쪽 유닛 | 오른쪽 유닛 |
| --- | --- | --- |
| 위 | — — — — — | <kbd>PgUp</kbd> <kbd>Ctrl+PgUp</kbd> <kbd>↑</kbd> <kbd>Ctrl+PgDn</kbd> <kbd>Delete</kbd> |
| 홈 | — <kbd>Ctrl</kbd> <kbd>Alt</kbd> <kbd>GUI</kbd> — | <kbd>PgDn</kbd> <kbd>←</kbd> <kbd>↓</kbd> <kbd>→</kbd> <kbd>&#92;</kbd> |
| 아래 | — — — — — | — <kbd>Home</kbd> <kbd>End</kbd> <kbd>Ctrl+Space</kbd> <kbd>Ctrl+Space</kbd> |
| 엄지 키 | <kbd>SYM</kbd> <kbd>Shift</kbd> | — — |

</details>

### 2 · Symbols (기호)

왼쪽 엄지의 **Backspace**를 누르고 있는 동안 사용할 수 있습니다.

![Symbols (기호)](../keymap/symbols.svg)

<details>
<summary>텍스트로 키 위치 보기</summary>

| 행 | 왼쪽 유닛 | 오른쪽 유닛 |
| --- | --- | --- |
| 위 | <kbd>1 / !</kbd> <kbd>2 / @</kbd> <kbd>3 / #</kbd> <kbd>4 / $</kbd> <kbd>5 / %</kbd> | <kbd>6 / ^</kbd> <kbd>7 / &amp;</kbd> <kbd>8 / &#42;</kbd> <kbd>9 / (</kbd> <kbd>0 / )</kbd> |
| 홈 | <kbd>&#96; / ~</kbd> <kbd>Sticky Ctrl</kbd> <kbd>Sticky Alt</kbd> <kbd>Sticky GUI</kbd> <kbd>Sticky Ctrl+Alt</kbd> | <kbd>&#92; / &#124;</kbd> <kbd>- / &#95;</kbd> <kbd>= / +</kbd> <kbd>&#91; / {</kbd> <kbd>&#93; / }</kbd> |
| 아래 | — — — — — | — — — — <kbd>Enter</kbd> |
| 엄지 키 | — — | <kbd>Shift</kbd> <kbd>NAV</kbd> |

</details>

### 3 · Adjust (설정)

왼쪽 엄지의 **Backspace**와 오른쪽 엄지의 **Space**를 동시에 누르고 있는 동안 사용할 수 있습니다.

![Adjust (설정)](../keymap/adjust.svg)

<details>
<summary>텍스트로 키 위치 보기</summary>

| 행 | 왼쪽 유닛 | 오른쪽 유닛 |
| --- | --- | --- |
| 위 | <kbd>BT 1</kbd> <kbd>BT 2</kbd> <kbd>BT 3</kbd> <kbd>BT 4</kbd> <kbd>Clear BT</kbd> | <kbd>Sleep</kbd> — — <kbd>Brightness −</kbd> <kbd>Brightness +</kbd> |
| 홈 | — — — — — | — — — <kbd>Volume −</kbd> <kbd>Volume +</kbd> |
| 아래 | <kbd>Bootloader</kbd> — — — — | — — — — <kbd>Bootloader</kbd> |
| 엄지 키 | — — | — — |

</details>

GUI는 Windows의 Windows 키, macOS의 Command(⌘) 키입니다. BT 1~4는 Bluetooth 프로필입니다. Clear BT는 저장된 페어링을 지웁니다.

## 엄지 키와 단축 동작

- Shift를 누른 채 Backspace를 짧게 누르면 Alt + Backspace(macOS에서는 Option + Backspace)가 입력됩니다.
- Symbols 레이어에서 두 문자가 표시된 키는 짧게 누르면 첫 문자, 길게 누르면 Shift가 적용된 문자가 입력됩니다. 문자는 미국식 키보드 배열을 기준으로 표시합니다. 스티키 수정 키는 다음 키에 적용됩니다.
- Navigation과 Symbols가 동시에 활성화되어 있는 동안 Adjust를 사용할 수 있습니다.

## 소스 및 빌드

키맵과 물리 배열은 [`boards/shields/forager`](../../boards/shields/forager)에 있고 빌드 매트릭스는 [`build.yaml`](../../build.yaml)에 있습니다. 변경을 푸시하면 GitHub Actions가 실행되며 **Run workflow**에서 수동 빌드도 시작할 수 있습니다. 이 펌웨어는 [caksoylar](https://github.com/caksoylar/zmk-rgbled-widget)의 RGB LED 상태 위젯을 사용합니다.

Super 브랜치에서는 `super_nrf52840_s140_v6` 실드가 세 가지 빌드 모두에 `0x26000` 이상 `0xAD000` 미만의 앱 영역을 지정합니다. 별도 ZMK 구성에서 이 모듈을 사용하려면 west 리비전을 `super-nrf52840`으로 설정하고 빌드 매트릭스의 보드, 실드, Studio 스니펫을 사용합니다.
