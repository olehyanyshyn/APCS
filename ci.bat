@echo off
if not exist ".venv\" (
    python -m venv .venv
    if errorlevel 1 exit /b 1
)

.venv\Scripts\python -m pip install -r requirements.txt
if errorlevel 1 exit /b 1

.venv\Scripts\python -m pytest -v
if errorlevel 1 exit /b 1

if not exist "dist\" mkdir dist
if errorlevel 1 exit /b 1

copy /Y src\hello.py dist\
if errorlevel 1 exit /b 1

copy /Y src\add.py dist\
if errorlevel 1 exit /b 1
