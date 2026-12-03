@echo off
rem Double-clic pour installer RustDesk + activer le Wake-on-LAN.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
