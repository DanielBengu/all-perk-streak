@echo off
set URL=https://deadbydaylight.wiki.gg/

powershell -ExecutionPolicy Bypass -File update_killers.ps1 "%URL%"

pause