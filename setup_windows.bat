@echo off
setlocal
cd /d "%~dp0"
title Mattermost GIF Toolkit Setup

set "VENV_DIR=.venv"
set "PYTHON_CMD="

echo ========================================
echo Mattermost GIF Toolkit - Environment Setup
echo ========================================
echo.

where py >nul 2>&1
if not errorlevel 1 set "PYTHON_CMD=py -3"

if not defined PYTHON_CMD (
    where python >nul 2>&1
    if not errorlevel 1 set "PYTHON_CMD=python"
)

if not defined PYTHON_CMD (
    echo [ERROR] Python was not found.
    echo Install Python 3.10 or newer and run this file again.
    echo https://www.python.org/downloads/
    goto :error
)

if not exist "%VENV_DIR%\Scripts\python.exe" (
    echo [1/5] Creating the .venv virtual environment...
    %PYTHON_CMD% -m venv "%VENV_DIR%"
    if errorlevel 1 goto :error
) else (
    echo [1/5] Reusing the existing .venv environment.
)

echo [2/5] Activating the virtual environment...
call "%VENV_DIR%\Scripts\activate.bat"
if errorlevel 1 goto :error

echo [3/5] Updating pip...
python -m pip install --upgrade pip setuptools wheel
if errorlevel 1 goto :error

echo [4/5] Installing required packages...
python -m pip install -r requirements.txt
if errorlevel 1 goto :error

echo [5/5] Registering the Jupyter kernel...
python -m ipykernel install --user --name mattermost-gif --display-name "Python (Mattermost GIF)"
if errorlevel 1 goto :error

if not exist "input_gifs" mkdir "input_gifs"
if not exist "output_gifs" mkdir "output_gifs"

echo.
where gifsicle >nul 2>&1
if errorlevel 1 (
    echo [INFO] gifsicle is not installed. Pillow optimization will be used.
    echo See README.md if you want optional gifsicle compression.
) else (
    echo [OK] gifsicle was found and can be used for extra compression.
)

echo.
echo ========================================
echo Setup completed successfully.
echo Run run_windows.bat next.
echo ========================================
pause
exit /b 0

:error
echo.
echo [ERROR] Setup failed. Check the messages above.
pause
exit /b 1

