@echo off
title Kumas Stok - Dev Server
echo.
echo =============================================
echo   Proje baslatiliyor... (npm run dev)
echo =============================================
echo.

:: Proje klasörüne git (genelde gerekmez ama garanti olsun)
cd /d "%~dp0"

:: Node.js ve npm'nin varlığını basitçe kontrol et (isteğe bağlı)
where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [HATA] Node.js bulunamadi!
    echo https://nodejs.org/ adresinden LTS sürümünü indirip kurun.
    pause
    exit /b
)

:: npm run dev çalıştır
call npm run dev

echo.
echo Sunucu durduruldu. Herhangi bir tusa basin...
pause