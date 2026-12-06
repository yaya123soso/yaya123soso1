@echo off
rem Double-clic : sauvegarde tes fichiers perso sur la cle USB (pas les jeux).
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0sauvegarde.ps1"
