@echo off
setlocal
cd /d "%~dp0"
title Mattermost GIF Toolkit

if not exist ".venv\Scripts\python.exe" (
    echo The virtual environment does not exist.
    echo Running setup_windows.bat first...
    call setup_windows.bat
    if errorlevel 1 exit /b 1
)

call ".venv\Scripts\activate.bat"
if errorlevel 1 (
    echo [ERROR] Failed to activate the virtual environment.
    pause
    exit /b 1
)

if not exist "input_gifs" mkdir "input_gifs"
if not exist "output_gifs" mkdir "output_gifs"

echo Starting JupyterLab...
echo Press Ctrl+C in this window to stop the server.
python -m jupyter lab mattermost_gif_splitter.ipynb

if errorlevel 1 (
    echo.
    echo [ERROR] JupyterLab stopped with an error.
    pause
)
