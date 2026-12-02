@echo off
title 3Dedos - Tienda
cd /d "%~dp0backend"

echo ============================================
echo    3Dedos - Iniciando la tienda
echo ============================================
echo.

REM --- 1. Verificar que Python este instalado ---
python --version >nul 2>&1
if errorlevel 1 (
  echo [ERROR] No se encontro Python.
  echo Instalalo desde https://www.python.org/downloads/
  echo Al instalar, marca la casilla "Add Python to PATH".
  echo.
  pause
  exit /b
)

REM --- 2. Instalar dependencias si falta Flask (solo la primera vez) ---
python -c "import flask" >nul 2>&1
if errorlevel 1 (
  echo Instalando dependencias por primera vez, espera un momento...
  python -m pip install -r requirements.txt
  echo.
)

REM --- 3. Crear la base de datos si todavia no existe ---
if not exist "datos\3dedos.sqlite3" (
  echo Creando la base de datos...
  python crear_db.py
  echo.
)

echo Servidor iniciando en http://localhost:5000
echo Se abrira el navegador en unos segundos.
echo.
echo *** Para APAGAR el servidor: cierra esta ventana o presiona Ctrl + C ***
echo.

REM --- 4. Abrir el navegador despues de 3 segundos (mientras arranca el servidor) ---
start "" cmd /c "timeout /t 3 >nul & start http://localhost:5000"

REM --- 5. Encender el servidor (esta ventana queda ocupada mientras corre) ---
python app.py

echo.
echo El servidor se detuvo.
pause
