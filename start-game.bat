@echo off
title Trajectory Trainer
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
if errorlevel 1 (
    echo.
    echo The local game server stopped. Read the error above.
    pause
)

