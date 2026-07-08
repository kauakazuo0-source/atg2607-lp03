@echo off
:: Script de publicação automática para o repositório atg2607-lp03
:: Desenvolvido pelo DevOps / Arquiteto de Software

echo ====================================================
echo Preparando para publicar no GitHub...
echo Repositorio Remoto: https://github.com/kauakazuo0-source/atg2607-lp03.git
echo ====================================================
echo.

:: Verifica se o Git está instalado
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERRO] Git nao encontrado no PATH do sistema.
    echo Por favor, instale o Git antes de executar este script.
    pause
    exit /b 1
)

:: Verifica o status do repositório
echo Verificando status local...
git status
echo.

:: Confirmação do envio
set /p CONFIRM="Deseja realizar o push para a branch main? (S/N): "
if /i "%CONFIRM%" neq "S" (
    echo Envio cancelado pelo usuario.
    pause
    exit /b 0
)

echo Enviando alteracoes para o GitHub remoto...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ====================================================
    echo [SUCESSO] Seu projeto foi publicado com sucesso!
    echo Acesse: https://github.com/kauakazuo0-source/atg2607-lp03
    echo ====================================================
) else (
    echo.
    echo ====================================================
    echo [FALHA] Nao foi possivel realizar o push.
    echo Verifique se voce possui permissao de escrita no repositorio 
    echo ou se precisa autenticar sua conta GitHub no terminal.
    echo Dica: Execute 'git credential-manager configure' ou configure SSH keys.
    echo ====================================================
)

pause
