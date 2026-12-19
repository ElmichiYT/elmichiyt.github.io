@echo off
REM Es para saber si se usa una versión de Windows muy vieja.
if not exist "C:\Windows\System32\curl.exe" (
    echo Su Windows es una versión demasiado vieja para este script.
    echo El script no puede continuar.
    pause
    exit /b 1
)

net session >nul 2>&1
if errorlevel 2 (
    echo Ejecuta este script como Administrador.
    pause >nul
    exit /b 1
)

chcp 65001 >nul
setlocal
title WinUtil v1.0 ^| por ElmichiYT
:main
set SELECT=
cls
echo ╔═════════════════════════════════════════╗
echo ║                 WinUtil                 ║
echo ║            Escrito con Batch            ║
echo ╚═════════════════════════════════════════╝
echo Este script Batch sirve para reparar
echo y/o mejorar su Windows.
echo Escriba el número de la opción y presione Enter.
echo.
echo [1] Borrar caché de iconos (Volverán a generarse)
echo [2] Activar Windows gratis (EXTERNO^)
echo [3] Borrar archivos temporales
echo.
echo [0] Salir
echo.
set /p SELECT="> "

If "%SELECT%"=="0" exit /b
if "%SELECT%"=="1" GOTO :delete_icons
If "%SELECT%"=="2" GOTO :activate_windows
If "%SELECT%"=="3" GOTO :delete_temp
goto :main


:delete_icons
cls
echo -^> Deteniendo Explorador de Archivos... (necesario^)
taskkill /F /IM explorer.exe >nul 2>&1
echo -^> Borrando toda la caché de iconos...
del /a /f /q "%LocalAppData%\IconCache.db" "%LocalAppData%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
echo -^> Iniciando Explorador de Archivos...
start explorer.exe
echo -^> Proceso terminado....
pause
goto :main

:activate_windows
cls
echo -^> Comprobando si PowerShell está instalado...
where /Q powershell

if errorlevel 0 ( echo Encontrado. ) else (
    echo PowerShell no está instalado.
    echo No puede utilizar esta función en este momento.
    pause >nul
    goto :main
)

echo -^> Comprobando si cURL está instalado...
where /Q curl
if errorlevel 0 ( echo Encontrado. ) else (
    echo cURL no está instalado.
    echo No puede utilizar esta función en este momento.
    pause >nul
    goto :main
)

set "MAS_SCRIPT=%temp%\MAS.ps1"
echo -^> Descargando script de PowerShell...
curl -sSLf -o "%MAS_SCRIPT%" "get.activated.win"
if not exist "%MAS_SCRIPT%" (
    echo Se produjo un error en el proceso
    pause
    goto :main
)

echo -^> Ejecutando...
start /wait cmd /c "powershell.exe -NoProfile -ExecutionPolicy Bypass -File ^"%MAS_SCRIPT%^""
echo -^> Ejecución finalizada.
pause
if exist "%MAS_SCRIPT%" del /F /Q "%MAS_SCRIPT%" >nul 2>&1
goto :main

:delete_temp
cls
echo -^> Eliminando archivos temporales...
echo USUARIO...
del /F /S /Q "%temp%" >nul 2>&1
rd /S /Q "%temp%\*" >nul 2>&1
mkdir "%temp%" >nul 2>&1
echo SISTEMA...
del /F /S /Q "C:\Windows\Temp" >nul 2>&1
rd /S /Q "C:\Windows\Temp\*" >nul 2>&1
mkdir "C:\Windows\Temp" >nul 2>&1
echo -^> Limpieza finalizada.
pause
goto :main