@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

set "VENV_DIR=.venv"
set "PYTHON_CMD="

echo ========================================
echo Mattermost GIF 도구 가상환경 설치
echo ========================================
echo.

where py >nul 2>&1
if not errorlevel 1 set "PYTHON_CMD=py -3"

if not defined PYTHON_CMD (
    where python >nul 2>&1
    if not errorlevel 1 set "PYTHON_CMD=python"
)

if not defined PYTHON_CMD (
    echo [오류] Python을 찾지 못했습니다.
    echo Python 3.10 이상을 설치한 뒤 다시 실행해주세요.
    echo https://www.python.org/downloads/
    goto :error
)

if not exist "%VENV_DIR%\Scripts\python.exe" (
    echo [1/5] .venv 가상환경을 생성합니다...
    %PYTHON_CMD% -m venv "%VENV_DIR%"
    if errorlevel 1 goto :error
) else (
    echo [1/5] 기존 .venv를 재사용합니다.
)

echo [2/5] 가상환경을 활성화합니다...
call "%VENV_DIR%\Scripts\activate.bat"
if errorlevel 1 goto :error

echo [3/5] pip를 업데이트합니다...
python -m pip install --upgrade pip setuptools wheel
if errorlevel 1 goto :error

echo [4/5] 필요한 패키지를 설치합니다...
python -m pip install -r requirements.txt
if errorlevel 1 goto :error

echo [5/5] Jupyter 커널을 등록합니다...
python -m ipykernel install --user --name mattermost-gif --display-name "Python (Mattermost GIF)"
if errorlevel 1 goto :error

if not exist "input_gifs" mkdir "input_gifs"
if not exist "output_gifs" mkdir "output_gifs"

echo.
where gifsicle >nul 2>&1
if errorlevel 1 (
    echo [안내] gifsicle은 설치되어 있지 않습니다.
    echo Pillow 최적화만으로도 실행되며, 추가 압축이 필요하면 README를 확인하세요.
) else (
    echo [확인] gifsicle이 설치되어 있어 추가 GIF 압축을 사용할 수 있습니다.
)

echo.
echo ========================================
echo 설치 완료
echo 이제 run_windows.bat을 실행하세요.
echo ========================================
pause
exit /b 0

:error
echo.
echo 설치 중 오류가 발생했습니다. 위 오류 내용을 확인해주세요.
pause
exit /b 1

