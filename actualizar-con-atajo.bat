
@echo off
cd /d "C:\Cursos\CiberSeguridad"

echo ============================
echo   ACTUALIZANDO GITHUB
echo ============================

git add .

git diff --cached --quiet
if %errorlevel%==0 (
    echo No hay cambios nuevos.
    pause
    exit /b
)

set /p mensaje="Escribe el mensaje del commit: "

if "%mensaje%"=="" set mensaje=Actualizacion de ciberseguridad

git commit -m "%mensaje%"

if errorlevel 1 (
    echo Error al crear el commit.
    pause
    exit /b 1
)

git push

pause
