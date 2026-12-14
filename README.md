# Mattermost GIF 격자 분할 도구

움직이는 GIF 한 장을 여러 개의 작은 GIF로 나누고, Mattermost 커스텀 이모지에 올릴 수 있도록 자동으로 이름을 붙여주는 도구입니다.

예를 들어 `miku`라는 이름으로 `8 × 3` 분할하면 다음과 같이 생성됩니다.

```text
miku_a01.gif ~ miku_a08.gif
miku_b01.gif ~ miku_b08.gif
miku_c01.gif ~ miku_c08.gif
```

Mattermost에 붙여넣을 이모지 코드도 자동으로 만들어집니다.

```text
:miku_a01::miku_a02::miku_a03::miku_a04::miku_a05::miku_a06::miku_a07::miku_a08:
:miku_b01::miku_b02::miku_b03::miku_b04::miku_b05::miku_b06::miku_b07::miku_b08:
:miku_c01::miku_c02::miku_c03::miku_c04::miku_c05::miku_c06::miku_c07::miku_c08:
```

## 주요 기능

- 입력 폴더에 넣은 GIF 자동 인식
- 원본 비율에 맞는 `N × M` 격자 추천
- 가벼움·균형·고화질 추천 제공
- 분할하기 전 전체 GIF 최적화
- GIF 격자 분할
- `_a01`, `_a02`, `_b01` 형식으로 자동 이름 지정
- 모든 조각의 반복 시간 싱크 검증
- `0.1×~1.0×` 재생 속도 조절
- Mattermost 붙여넣기 코드 자동 생성
- 결과물 ZIP 자동 생성
- 기존 결과물을 덮어쓰지 않고 새 폴더에 저장

## 필요한 환경

- Windows 10 또는 Windows 11
- Python 3.10 이상
- 인터넷 연결 — 최초 패키지 설치 시에만 필요

Python이 없다면 아래 주소에서 먼저 설치합니다.

<https://www.python.org/downloads/>

Python 설치 화면에서는 가능하면 `Add Python to PATH`를 체크합니다.

## 폴더 구성

압축을 해제하면 다음 파일이 들어 있습니다.

```text
mattermost_gif_toolkit/
├─ mattermost_gif_splitter.ipynb
├─ setup_windows.bat
├─ run_windows.bat
├─ requirements.txt
└─ README.md
```

설치 또는 실행 후에는 다음 폴더가 자동으로 생성됩니다.

```text
mattermost_gif_toolkit/
├─ .venv/
├─ input_gifs/
└─ output_gifs/
```

- `.venv`: 이 도구 전용 파이썬 가상환경
- `input_gifs`: 분할할 원본 GIF를 넣는 폴더
- `output_gifs`: 처리된 GIF와 코드를 저장하는 폴더

## 최초 설치 방법

처음 사용할 때 한 번만 진행합니다.

1. ZIP 파일의 압축을 해제합니다.
2. 압축을 해제한 폴더에서 `setup_windows.bat`을 더블클릭합니다.
3. 가상환경과 패키지가 설치될 때까지 기다립니다.
4. `설치 완료` 메시지가 나오면 아무 키나 눌러 창을 닫습니다.

설치 스크립트가 자동으로 처리하는 작업은 다음과 같습니다.

- `.venv` 가상환경 생성
- pip 업데이트
- Pillow 설치
- ipywidgets 설치
- JupyterLab 설치
- ipykernel 설치
- `Python (Mattermost GIF)` 커널 등록
- 입력 및 출력 폴더 생성

## 사용 방법

### 1. 원본 GIF 넣기

분할할 GIF 파일을 `input_gifs` 폴더에 넣습니다.

여러 GIF를 넣어두어도 노트북 화면에서 원하는 파일을 선택할 수 있습니다.

### 2. 프로그램 실행하기

`run_windows.bat`을 더블클릭합니다.

잠시 기다리면 브라우저에서 JupyterLab과 `mattermost_gif_splitter.ipynb`가 열립니다.

### 3. 노트북 실행하기

노트북의 셀을 위에서부터 차례대로 실행합니다.

상단 메뉴에서 다음 기능을 사용할 수도 있습니다.

```text
Run → Run All Cells
```

가상환경 설치를 이미 완료했다면 `%pip install` 셀은 다시 실행해도 문제없습니다.

### 4. GIF와 격자 선택하기

화면에서 처리할 GIF를 선택합니다.

도구가 원본 GIF의 크기와 비율을 확인하고 다음 격자를 추천합니다.

- 가벼움: 조각 수가 적어 업로드와 로딩이 빠름
- 균형: 화질과 조각 수의 균형을 맞춘 기본 추천
- 고화질: 조각 수가 많지만 세부 표현이 좋음

`N`과 `M`의 의미는 다음과 같습니다.

```text
N = 가로 칸 수
M = 세로 칸 수
```

예를 들어 `N=8`, `M=3`이면 총 24개로 나뉩니다.

```text
8 × 3 = 24개
```

### 5. 이모지 이름 입력하기

Mattermost에서 사용할 기본 이름을 입력합니다.

권장 형식:

```text
영문 소문자 + 숫자 + 밑줄(_) + 하이픈(-)
```

예시:

```text
miku
dynamic_miku
calcifer_numnum
chika-turn
```

공백이나 지원하지 않는 문자는 자동으로 밑줄로 정리됩니다.

### 6. 최적화 및 분할 시작하기

`최적화 및 분할 시작` 버튼을 누릅니다.

필요하면 `재생 속도` 슬라이더로 출력 GIF의 속도를 조절합니다.

```text
1.0× = 원본 속도
0.8× = 원본보다 조금 느리게
0.5× = 원본의 절반 속도
0.1× = 원본보다 10배 느리게
```

재생 속도는 모든 조각에 동일하게 적용되므로 조각 사이의 반복 싱크는 유지됩니다.

다음 그림은 `8 × 3` 격자를 선택했을 때의 처리 순서입니다.

```mermaid
flowchart TD
    A["원본 GIF 읽기"] --> B["재생 속도에 맞춰 프레임 시간 조정<br/>원본 비율을 유지하며 격자에 맞추기"]
    B --> C["전체 GIF 최적화"]
    C --> D["8열 × 3행으로 분할<br/>조각 24개에 행·열 이름 붙이기"]
    D --> E["붙여넣기 코드 생성<br/>mattermost_codes.txt"]
    E --> F["각 조각의 한 바퀴 재생 시간을<br/>최적화한 GIF와 비교"]
    F --> G["결과 폴더 전체를 ZIP으로 압축"]
```

반복 시간이 다른 조각이 있어도 ZIP은 생성됩니다. 업로드 전에 노트북에서 검증 결과를 확인하세요.

## 출력 결과

결과는 `output_gifs` 폴더 아래에 저장됩니다.

```text
output_gifs/
└─ miku/
   ├─ miku_optimized.gif
   ├─ miku_a01.gif
   ├─ miku_a02.gif
   ├─ ...
   ├─ miku_c08.gif
   └─ mattermost_codes.txt
```

같은 이름의 출력 폴더가 이미 있으면 기존 결과물을 덮어쓰지 않고 날짜와 시간이 붙은 새 폴더를 만듭니다.

```text
miku_20260826_153000
```

결과 폴더 전체를 묶은 ZIP 파일도 함께 생성됩니다.

## 권장 설정

싱크와 용량의 균형을 우선한다면 다음 설정을 권장합니다.

```text
조각 크기: 80 또는 96
색상 수: 128
손실 압축: 30
재생 속도: 1.0× 또는 원하는 속도
```

화질을 우선한다면 다음처럼 설정합니다.

```text
조각 크기: 128
색상 수: 256
손실 압축: 0~20
```

조각 수가 많거나 각 GIF의 용량이 크면 Mattermost에서 불러오는 시간이 길어지고 최초 재생 싱크가 어긋날 가능성이 커집니다.

## gifsicle 추가 설치 — 선택 사항

`gifsicle`이 없어도 Pillow를 사용해 정상적으로 최적화됩니다.

더 강한 GIF 압축이 필요하면 선택적으로 설치할 수 있습니다.

Scoop을 사용하는 경우:

```powershell
scoop install gifsicle
```

Chocolatey를 사용하는 경우 관리자 PowerShell에서:

```powershell
choco install gifsicle
```

설치가 끝나면 실행 중인 JupyterLab을 완전히 종료하고 `run_windows.bat`을 다시 실행합니다. 노트북이 `gifsicle`을 자동으로 인식합니다.

## VS Code에서 사용하는 방법

JupyterLab 대신 VS Code에서도 실행할 수 있습니다.

1. VS Code에서 `mattermost_gif_splitter.ipynb`를 엽니다.
2. 우측 상단의 `커널 선택`을 누릅니다.
3. `Python (Mattermost GIF)`를 선택합니다.
4. 셀을 위에서부터 실행합니다.

## 싱크 관련 참고사항

도구는 모든 GIF 조각의 전체 반복 시간을 동일하게 유지합니다.

한 조각에서 화면 변화가 없는 연속 프레임은 GIF 인코더가 하나의 긴 프레임으로 합칠 수 있습니다. 이 경우에도 합쳐진 프레임의 재생 시간은 그대로 유지되므로 반복 싱크에는 문제가 없습니다.

다만 Mattermost와 브라우저는 각 GIF 파일을 서로 독립적으로 다운로드하고 재생합니다. 따라서 네트워크 속도나 캐시 상태에 따른 최초 시작 시점의 차이까지 완전히 강제할 수는 없습니다.

다음 방법으로 시작 오차를 줄일 수 있습니다.

- 조각 크기를 지나치게 크게 설정하지 않기
- 색상 수를 128 정도로 설정하기
- 손실 압축을 20~40 정도로 사용하기
- 총 조각 수를 지나치게 늘리지 않기
- `gifsicle` 추가 압축 사용하기

## 문제 해결

### `Python을 찾지 못했습니다`가 표시되는 경우

Python 3.10 이상을 설치한 뒤 `setup_windows.bat`을 다시 실행합니다.

Python이 설치되어 있는데도 인식하지 못하면 Python을 재설치하면서 `Add Python to PATH`를 체크합니다.

### JupyterLab이 열리지 않는 경우

`setup_windows.bat`을 다시 실행한 뒤 `run_windows.bat`을 실행합니다.

명령 프롬프트 창에 오류가 표시되면 창을 닫지 말고 오류 내용을 확인합니다.

### GIF가 목록에 표시되지 않는 경우

- GIF가 `input_gifs` 폴더 안에 있는지 확인합니다.
- 파일 확장자가 `.gif`인지 확인합니다.
- 노트북에서 `GIF 다시 검색` 버튼을 누릅니다.

### GIF 조각이 너무 흐린 경우

- 조각 크기를 128로 높입니다.
- 색상 수를 256으로 높입니다.
- 손실 압축을 0~20으로 낮춥니다.

### 파일 용량이 너무 큰 경우

- 조각 크기를 64~96으로 낮춥니다.
- 색상 수를 64 또는 128로 낮춥니다.
- 손실 압축을 30~50으로 높입니다.
- 더 작은 `N × M` 격자를 사용합니다.

## 가상환경 초기화

가상환경에 문제가 생겼다면 도구 폴더 안의 `.venv` 폴더만 삭제합니다.

그다음 `setup_windows.bat`을 다시 실행하면 새 가상환경이 생성됩니다.

`input_gifs`와 `output_gifs` 폴더는 삭제되지 않으므로 원본 GIF와 결과물에는 영향을 주지 않습니다.

## 종료 방법

JupyterLab을 종료하려면 브라우저 탭을 닫고 `run_windows.bat` 명령 프롬프트 창에서 다음 키를 누릅니다.

```text
Ctrl + C
```

종료 여부를 묻는 메시지가 나오면 `y`를 입력합니다.
