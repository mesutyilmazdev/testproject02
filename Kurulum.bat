@echo off
chcp 65001 >nul
title Guvenli Kisi Tanima - Kurulum

cd /d "%~dp0"

:: Python veya py launcher var mi kontrol et (parantez kullanmadan; satir sonu hatasi onlenir)
set "PY=python"
python --version >nul 2>&1
if errorlevel 1 goto :TryPy
goto :PythonVar
:TryPy
py --version >nul 2>&1
if errorlevel 1 goto :PythonYok
set "PY=py"
:PythonVar

echo.
echo  Guvenli Kisi Tanima - Kurulum basladi...
echo.

if not exist "venv" (
    echo  [1/3] Program dosyalari hazirlaniyor...
    %PY% -m venv venv
    if errorlevel 1 (
        echo  Hata: Sanal ortam olusturulamadi.
        pause
        exit /b 1
    )
    echo  [2/3] Gerekli kutuphaneler yukleniyor (birkaç dakika surebilir)...
    call venv\Scripts\activate.bat
    pip install -r requirements.txt
    if errorlevel 1 goto :PipHata
) else (
    echo  [1/2] Program zaten kurulmus.
    call venv\Scripts\activate.bat
)

:: Masaustu kisayolu olustur (VBS kullanilir; guvenlik uyarisi azaltir)
if exist "%~dp0ShortcutOlustur.vbs" (
    echo  [3/3] Masaustune kisayol ekleniyor...
    wscript //nologo "%~dp0ShortcutOlustur.vbs" 2>nul
) else (
    echo  [3/3] Kisayol dosyasi bulunamadi; atlaniyor.
)

echo.
echo  ============================================
echo   Kurulum tamamlandi!
echo  ============================================
echo.
echo   Programi calistirmak icin:
echo   Masaustundeki "Guvenli Kisi Tanima" ikonuna
echo   cift tiklayin.
echo.
echo   Kapatmak icin: Kamera penceresinde Q tusuna basin.
echo.
pause
exit /b 0

:PythonYok
echo.
echo  [ ! ] Bilgisayarinizda Python bulunamadi.
echo.
echo  Otomatik kurulum deneniyor (Windows Paket Yoneticisi)...
echo.
where winget >nul 2>&1
if errorlevel 1 goto :PythonYokManuel

echo  Python yukleniyor (birkaç dakika surebilir)...
winget install Python.Python.3.12 --silent --accept-package-agreements --accept-source-agreements
if errorlevel 1 (
    echo  Otomatik kurulum basarisiz. Asagida manuel yontem var.
    goto :PythonYokManuel
)
echo.
echo  ============================================
echo   Python kuruldu!
echo  ============================================
echo.
echo   ONEMLI: Bu pencereyi KAPATIN ve "Kurulum.bat"
echo   dosyasina TEKRAR cift tiklayin. Boylece kurulum
echo   devam edecek.
echo.
pause
exit /b 0

:PythonYokManuel
echo.
echo  Otomatik kurulum yapilamadi veya winget yok.
echo.
echo  Manuel kurulum:
echo  1. Asagidaki adresten Python 3.8+ indirin:
echo     https://www.python.org/downloads/
echo  2. Kurulumda "Add Python to PATH" kutusunu ISARETLEYIN.
echo  3. Kurulum bitince bu pencereyi KAPATIP "Kurulum.bat"
echo     dosyasina TEKRAR cift tiklayin.
echo.
pause
exit /b 1

:PipHata
echo.
echo  Hata: Kutuphaneler yuklenemedi.
echo.
echo  (Cogunlukla "dlib" veya "CMake" hatasi olur.)
echo  CMake otomatik kurulum deneniyor...
echo.
where winget >nul 2>&1
if errorlevel 1 goto :PipHataSon
where cmake >nul 2>&1
if not errorlevel 1 goto :PipHataSon
winget install Kitware.CMake --silent --accept-package-agreements --accept-source-agreements 2>nul
if errorlevel 1 goto :PipHataSon
echo.
echo  CMake kuruldu. Bu pencereyi KAPATIN ve "Kurulum.bat"
echo  dosyasina TEKRAR cift tiklayin.
echo.
pause
exit /b 0
:PipHataSon
echo  Cozum: Ogretmeninize danisin veya asagiyi deneyin:
echo  1. https://cmake.org/download/ adresinden CMake indirin.
echo  2. Kurulumda "Add CMake to PATH" secin.
echo  3. Bu pencereyi kapatip Kurulum.bat'i tekrar calistirin.
echo.
pause
exit /b 1
