@echo off
rem 在 Windows 上运行一次即可生成 dist\刀具系统.exe（需要已安装 Python 3.9+）
cd /d "%~dp0"
python -m pip install --upgrade pywebview pyinstaller
python -m PyInstaller --noconfirm --onefile --windowed --name 刀具系统 ^
    --add-data "..\app;app" app.py
echo.
echo 完成：dist\刀具系统.exe
echo 把 exe 与 app 文件夹放在同一目录下即可使用（若单独发送 exe，它会自带 app 资源）。
pause
