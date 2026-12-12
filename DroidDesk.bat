@echo off
title DroidDesk v1.1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0DroidDesk_v1.1.ps1"
if errorlevel 1 pause
