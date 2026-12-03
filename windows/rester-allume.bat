@echo off
rem Double-clic : branche au chargeur, le PC ne se met plus en veille
rem (meme ecran ferme), donc il reste joignable par RustDesk.
rem Sur batterie, rien ne change.

net session >nul 2>&1
if errorlevel 1 (
    powershell.exe -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setactive SCHEME_CURRENT

echo.
echo  [OK] Branche au chargeur, le PC ne se met plus en veille, meme ecran ferme.
echo       Il reste joignable par RustDesk. Sur batterie, rien ne change.
echo.
echo  Quand tu pars : laisse-le ALLUME, BRANCHE, sur le Wi-Fi, ecran entrouvert.
echo.
pause
