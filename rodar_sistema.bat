@echo off
chcp 65001 >nul
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    set "PYTHON_CMD=py -3"
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        set "PYTHON_CMD=python"
    ) else (
        echo ERRO: Python nao encontrado.
        echo Instale o Python pelo site python.org e marque Add python.exe to PATH.
        echo Se abrir a Microsoft Store, desative os aliases python.exe e python3.exe nas Definicoes do Windows.
        pause
        exit /b 1
    )
)

%PYTHON_CMD% -m venv .venv
if errorlevel 1 goto erro
call .venv\Scripts\activate
if errorlevel 1 goto erro
python -m pip install --upgrade pip
if errorlevel 1 goto erro
python -m pip install -r requirements.txt
if errorlevel 1 goto erro
python main.py
pause
exit /b 0

:erro
echo.
echo ERRO: Nao foi possivel rodar o sistema.
pause
exit /b 1
