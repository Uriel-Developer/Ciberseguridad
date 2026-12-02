@echo off
cd /d "C:\Cursos\CiberSeguridad"

git add .

git diff --cached --quiet
if %errorlevel%==0 (
    echo No hay cambios pendientes.
    pause
    exit /b
)

git commit -m "Actualizacion de archivos"
git push

pause