@echo off
chcp 1251 >nul
setlocal enabledelayedexpansion

:: ====================================
:: ЗАГЛУШКИ — ИЗМЕНИТЬ ПОД СЕБЯ!
:: ====================================

set "CERT_THUMB=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
set "BACKUP_CERT=C:\Path\To\Your\Certificate.cer"
set "LAST_STATE=UNKNOWN"

:loop
rem РџСЂРѕРІРµСЂСЏРµРј VPN Р°РґР°РїС‚РµСЂ
ipconfig /all | findstr /i "Континент АП" >nul

if !errorlevel! equ 0 (
    if not "!LAST_STATE!"=="CONNECTED" (
        certutil -delstore -user My "!CERT_THUMB!" 2>nul
        set "LAST_STATE=CONNECTED"
    )
) else (
    if not "!LAST_STATE!"=="DISCONNECTED" (
        certutil -addstore -user My "!BACKUP_CERT!" 2>nul
        set "LAST_STATE=DISCONNECTED"
    )
)

timeout /t 2 >nul
goto loop