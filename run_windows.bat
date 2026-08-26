@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo 가상환경이 없습니다. 먼저 setup_windows.bat을 실행합니다.
    call setup_windows.bat
    if errorlevel 1 exit /b 1
)

call ".venv\Scripts\activate.bat"
if errorlevel 1 (
    echo 가상환경 활성화에 실패했습니다.
    pause
    exit /b 1
)

if not exist "input_gifs" mkdir "input_gifs"
if not exist "output_gifs" mkdir "output_gifs"

echo Jupyter Lab을 시작합니다...
echo 종료하려면 이 창에서 Ctrl+C를 누르세요.
python -m jupyter lab mattermost_gif_splitter.ipynb

if errorlevel 1 (
    echo.
    echo Jupyter Lab 실행 중 오류가 발생했습니다.
    pause
)

