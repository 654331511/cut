@echo off
rem 双击启动：调用同目录下的 PowerShell 启动脚本，不显示控制台窗口
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0启动刀具系统.ps1"
