@echo off
chcp 65001 >nul
title Guvenli Kisi Tanima

cd /d "%~dp0"

set "PY=python"
python --version >nul 2>&1
if errorlevel 1 goto :RunTryPy
goto :RunPyOk
:RunTryPy
py --version >nul 2>&1
if errorlevel 1 (
    echo Hata: Python bulunamadi. Once "Kurulum.bat" dosyasini calistirin.
    pause
    exit /b 1
)
set "PY=py"
:RunPyOk

if not exist "venv" (
    echo Sanal ortam olusturuluyor...
    %PY% -m venv venv
    if errorlevel 1 (
        echo Hata: Python bulunamadi veya venv olusturulamadi. Once "Kurulum.bat" calistirin.
        pause
        exit /b 1
    )
)

call venv\Scripts\activate.bat

if not defined VIRTUAL_ENV (
    echo Hata: Sanal ortam etkinlestirilemedi.
    pause
    exit /b 1
)

pip install -q -r requirements.txt 2>nul
if errorlevel 1 (
    echo Bagimliliklar yukleniyor...
    pip install -r requirements.txt
)

if not exist "%~dp0app.py" (
    echo Hata: app.py bulunamadi. Proje klasorunu kontrol edin.
    pause
    exit /b 1
)

python app.py

pause
