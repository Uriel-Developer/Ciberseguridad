
@echo off
setlocal EnableExtensions
title GIT COMMIT MANAGER - CYBERSECURITY
color 0B

set "REPO=C:\Cursos\CiberSeguridad"
cd /d "%REPO%" || exit /b 1

:MENU
cls
echo.
echo  ================================================
echo.
echo       GGGG  III  TTTTT     M   M  AAA  N   N
echo      G       I     T       MM MM A   A NN  N
echo      G  GG   I     T       M M M AAAAA N N N
echo      G   G   I     T       M   M A   A N  NN
echo       GGGG III    T       M   M A   A N   N
echo.
echo              GIT COMMIT MANAGER
echo.
echo  ================================================
echo.
echo   REPOSITORY: CiberSeguridad
echo   BRANCH: main
echo.
echo  [1] Actualizar GitHub
echo  [2] Consultar estado
echo  [3] Ver ultimos commits
echo  [4] Abrir GitHub
echo  [5] Salir
echo.
echo  ================================================
echo.
set /p "opcion= Selecciona una opcion: "

if "%opcion%"=="1" goto ACTUALIZAR
if "%opcion%"=="2" goto ESTADO
if "%opcion%"=="3" goto HISTORIAL
if "%opcion%"=="4" start "" "https://github.com/Uriel-Developer/Ciberseguridad" & goto MENU
if "%opcion%"=="5" exit /b
goto MENU

:ACTUALIZAR
cls
echo.
echo  ============ ACTUALIZAR REPOSITORIO ============
echo.
git add -A

git diff --cached --quiet
if not errorlevel 1 (
    echo No hay cambios pendientes.
    pause
    goto MENU
)

echo.
set /p "mensaje=Mensaje del commit: "
if not defined mensaje set "mensaje=Actualizacion de Ciberseguridad"

git commit -m "%mensaje%"
if errorlevel 1 (
    echo Error al crear el commit.
    pause
    goto MENU
)

echo.
echo Subiendo cambios a GitHub...
git push

if errorlevel 1 (
    echo Error en push. El commit sigue guardado localmente.
) else (
    echo.
    echo [OK] REPOSITORIO ACTUALIZADO
)

pause
goto MENU

:ESTADO
cls
git status
pause
goto MENU

:HISTORIAL
cls
git log -5 --oneline
pause
goto MENU
