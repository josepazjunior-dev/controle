@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo =====================================================
echo  Controle Financeiro 2026 - Gerador de EXE Windows
echo =====================================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
    set "PYTHON_CMD=py -3"
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        set "PYTHON_CMD=python"
    ) else (
        echo ERRO: Python nao encontrado no Windows.
        echo.
        echo Como resolver:
        echo 1. Instale o Python pelo site python.org.
        echo 2. Durante a instalacao, marque a opcao: Add python.exe to PATH.
        echo 3. Se aparecer o aviso da Microsoft Store, desative os aliases:
        echo    Definicoes ^> Aplicacoes ^> Definicoes avancadas da aplicacao ^> Aliases de execucao de aplicacoes.
        echo    Desative python.exe e python3.exe.
        echo.
        pause
        exit /b 1
    )
)

echo Usando: %PYTHON_CMD%
%PYTHON_CMD% --version
if errorlevel 1 goto erro

echo.
echo Criando ambiente virtual...
%PYTHON_CMD% -m venv .venv
if errorlevel 1 goto erro

call .venv\Scripts\activate
if errorlevel 1 goto erro

echo.
echo Instalando dependencias...
python -m pip install --upgrade pip
if errorlevel 1 goto erro
python -m pip install -r requirements.txt
if errorlevel 1 goto erro

echo.
echo Gerando EXE com PyInstaller...
python -m PyInstaller --noconfirm --clean --windowed --name "Controle Financeiro 2026" --add-data "app;app" main.py
if errorlevel 1 goto erro

echo.
echo =====================================================
echo EXE gerado com sucesso em:
echo dist\Controle Financeiro 2026\Controle Financeiro 2026.exe
echo.
echo O banco SQLite sera salvo em:
echo %%LOCALAPPDATA%%\ControleFinanceiro2026\financeiro_2026.db
echo =====================================================
echo.
pause
exit /b 0

:erro
echo.
echo ERRO: O processo falhou. Leia a mensagem acima.
echo Se o problema for Python nao encontrado, instale o Python e marque Add python.exe to PATH.
echo.
pause
exit /b 1
