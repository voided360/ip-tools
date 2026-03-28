@echo off
chcp 65001 >nul
echo.
echo              iconpingeer
echo              _ _ _ _ _ _
echo
echo  [38;5;27m ^╚==^> Enter An Ip Address Below.
echo.
echo [38;5;197m^╔═══[root@iconpingeer^]
set /p ip=[38;5;197m^╚══^> 
title 4kHub ^> %ip%
cls
echo [38;5;197m-----------------------------------
echo [38;5;197mIP Address selected: %ip%
echo [38;5;197m-----------------------------------
echo [38;5;27m^╔═══[root@iconpinger^]
echo [38;5;27m^╚══^> %ip%
echo.

setlocal ENABLEDELAYEDEXPANSION
echo [38;5;197mLocation:
echo.
curl -s http://ipinfo.io/%ip%/json > "%temp%\geo_response.json"
if not exist "%temp%\geo_response.json" (
    echo Failed to retrieve data. Ensure curl is installed and available in your PATH.
    exit /b
)
type "%temp%\geo_response.json"

for /f "tokens=* delims=" %%A in ('type "%temp%\geo_response.json" ^| findstr "city region country"') do (
    echo %%A
)

del "%temp%\geo_response.json"

echo.
echo.
echo.
echo Press Any Key To Exit.
pause
goto exit




echo [38;5;197mThis windows will now close.
timeout /t 3 /nobreak >nul
exit /b
