@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ================================================
echo   Kumas Stok Takip - Windows Build Script
echo ================================================
echo.

:: IMPORTANT: Change to the directory where this batch file is located
cd /d "%~dp0"
echo [INFO] Calisma dizini: %CD%
echo.

:: Check if package.json exists in current directory
if not exist "package.json" (
    echo [HATA] package.json bulunamadi!
    echo [HATA] Lutfen bu dosyayi proje klasorunde calistirin.
    echo.
    echo Mevcut dizin: %CD%
    echo.
    pause
    exit /b 1
)

:: Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [HATA] Node.js yuklu degil veya PATH'te bulunamadi!
    echo Lutfen Node.js'i indirin: https://nodejs.org/
    echo.
    echo Kurulum sonrasi bilgisayari yeniden baslatin.
    pause
    exit /b 1
)

:: Display Node.js version
echo [INFO] Node.js versiyonu:
node --version
echo.

:: Check if npm is available
where npm >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [HATA] npm bulunamadi!
    pause
    exit /b 1
)

echo [INFO] npm versiyonu:
call npm --version
echo.

:: Create build-resources folder if it doesn't exist
if not exist "build-resources" (
    echo [INFO] build-resources klasoru olusturuluyor...
    mkdir build-resources
)

:: Check for icon.ico
if not exist "build-resources\icon.ico" (
    echo.
    echo [UYARI] build-resources\icon.ico bulunamadi!
    echo [INFO] Varsayilan ikon kullanilacak.
    echo [INFO] Kendi ikonunuzu eklemek icin: https://convertico.com/
    echo.
)

:: Clean previous builds
if exist "node_modules" (
    echo [INFO] Onceki node_modules bulundu, devam ediliyor...
) else (
    echo [INFO] Ilk kurulum yapiliyor...
)

:: Install dependencies
echo.
echo [INFO] Bagimliliklar yukleniyor... (Bu islem birkaç dakika surebilir)
echo.
call npm install
if %ERRORLEVEL% neq 0 (
    echo.
    echo [HATA] Bagimliliklarin yuklenmesi basarisiz!
    echo.
    echo Olasi cozumler:
    echo   1. Komutu yonetici olarak calistirin
    echo   2. Antivirus programini gecici olarak kapatin
    echo   3. Asagidaki komutu manuel olarak calistirin:
    echo      cd "%CD%"
    echo      npm install
    echo.
    pause
    exit /b 1
)

echo.
echo [BASARILI] Bagimliliklar yuklendi!
echo.

:: Ask user which build type
echo ================================================
echo   Derleme Tipi Secin:
echo ================================================
echo.
echo   1. Kurulum Dosyasi (Setup wizard - Install/Uninstall)
echo   2. Tasinabilir (Tek .exe dosyasi, kurulum gerektirmez)
echo   3. Her Ikisi
echo.
set /p BUILD_TYPE="Seciminiz (1, 2 veya 3): "

echo.
echo [INFO] Next.js uygulamasi derleniyor...
call npm run build
if %ERRORLEVEL% neq 0 (
    echo [HATA] Next.js derlemesi basarisiz!
    pause
    exit /b 1
)

if "%BUILD_TYPE%"=="1" (
    echo.
    echo [INFO] Kurulum dosyasi olusturuluyor...
    call npm run electron:build
) else if "%BUILD_TYPE%"=="2" (
    echo.
    echo [INFO] Tasinabilir surum olusturuluyor...
    call npm run electron:build:portable
) else if "%BUILD_TYPE%"=="3" (
    echo.
    echo [INFO] Her iki surum de olusturuluyor...
    call npm run electron:build
    call npm run electron:build:portable
) else (
    echo [HATA] Gecersiz secim!
    pause
    exit /b 1
)

if %ERRORLEVEL% neq 0 (
    echo.
    echo [HATA] Derleme basarisiz! Yukaridaki hatalari kontrol edin.
    pause
    exit /b 1
)

echo.
echo ================================================
echo   DERLEME BASARIYLA TAMAMLANDI!
echo ================================================
echo.
echo Calistirilaabilir dosyalar burada:
echo   %CD%\dist-electron\
echo.
echo Klasor aciliyor...
explorer "dist-electron"
echo.
pause
