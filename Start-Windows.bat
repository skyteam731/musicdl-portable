@echo off
setlocal
cd /d "%~dp0"
set "UV_PYTHON_INSTALL_DIR=%CD%\.python"
set "UV_CACHE_DIR=%CD%\.cache"
set "UV=%CD%\runtime-tools\uv-windows-x64.exe"
if exist ".venv\Scripts\python.exe" goto check
echo First run requires internet to install Python and Musicdl.
"%UV%" python install 3.12 --no-bin --no-registry
if errorlevel 1 goto fail
"%UV%" venv --managed-python --python 3.12 .venv
if errorlevel 1 goto fail
:check
".venv\Scripts\python.exe" -c "import importlib.metadata as m; assert m.version('musicdl') == '2.14.2'" >nul 2>&1
if not errorlevel 1 goto run
"%UV%" pip install --python ".venv\Scripts\python.exe" "musicdl==2.14.2" --index-url https://pypi.org/simple
if errorlevel 1 goto fail
:run
".venv\Scripts\python.exe" -c "import sys; sys.argv[0]='musicdl'; from musicdl.musicdl import MusicClientCMD; MusicClientCMD()" %*
if errorlevel 1 goto fail
pause
exit /b 0
:fail
echo Setup or launch failed. See the error above.
pause
exit /b 1
