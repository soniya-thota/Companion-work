@echo off
setlocal
where py >nul 2>nul
if not errorlevel 1 (
    py -3 "%~dp0companion.py" %*
) else (
    python "%~dp0companion.py" %*
)
if errorlevel 1 (
    echo.
    echo The app could not start. Make sure Python 3.10 or newer with Tkinter is installed.
    pause
    exit /b 1
)
