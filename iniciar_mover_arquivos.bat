@echo off
:: Caminho para o script PowerShell — ajuste se necessário
set SCRIPT=%USERPROFILE%\github\organizador_GuitarPro\mover_arquivos.ps1

:: Inicia o script minimizado, sem abrir janela extra
start /min powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File "%SCRIPT%"
exit
