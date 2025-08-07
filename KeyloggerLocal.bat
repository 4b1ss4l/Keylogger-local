@echo off
setlocal enabledelayedexpansion

REM -- Configuração para inicializar com Windows --
if not exist "%appdata%\Microsoft\Windows\Start Menu\Programs\Startup\KeyloggerLocal.lnk" (
    echo Criar atalho para iniciar com Windows? (s/n)
    set /p bootchoice=
    if /i "%bootchoice%"=="s" (
        powershell "$s=(New-Object -COM WScript.Shell).CreateShortcut('%appdata%\Microsoft\Windows\Start Menu\Programs\Startup\KeyloggerLocal.lnk');$s.TargetPath='%~dp0KeyloggerLocal.bat';$s.Save()"
        echo Atalho adicionado à inicialização!
    ) else (
        echo Nao foi adicionado a inicializacao.
    )
)

REM -- Arte ASCII --
echo =============================
echo  --  KEYLOGGER LOCAL V1.0  --
echo =============================
echo  __    __                
echo /  \~~/  \               
echo (   ..   )    KEYLOGGER  
echo  \_-__-_/
echo =============================

echo.
echo Digite 1 para continuar...
set /p choice=

REM -- Instrução principal --
if "%choice%"=="1" (
    REM -- Loop de captura simulada de teclas --
    :keyboardloop
    if exist "stop.key" (
        echo O keylogger foi parado.
        del "stop.key"
        exit
    )
    echo Pressione uma tecla (escreva e pressione Enter, ou digite 'sair' para terminar):
    set /p keypressed=
    if /i "!keypressed!"=="sair" exit
    echo [+] !keypressed!>>"Keys pressed.txt"
    goto keyboardloop
) else (
    echo Encerrando...
    exit
)
