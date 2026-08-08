@echo off
setlocal
title SUBIR CENTRAL LOTERIAS PARA GITHUB
cd /d "%~dp0"

echo ============================================================
echo CENTRAL DE LOTERIAS - ENVIO COMPLETO PARA GITHUB
echo ============================================================
echo.
where git >nul 2>nul
if errorlevel 1 (
  echo ERRO: Git nao esta instalado no computador.
  echo Instale Git for Windows e execute este arquivo novamente.
  echo https://git-scm.com/download/win
  pause
  exit /b 1
)

echo Cole abaixo o endereco do seu repositorio GitHub.
echo Exemplo: https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
echo.
set /p REPO=Repositorio: 

if "%REPO%"=="" (
  echo Endereco nao informado.
  pause
  exit /b 1
)

if not exist ".git" (
  git init
)

git branch -M main
git add -A

git diff --cached --quiet
if errorlevel 1 (
  git commit -m "Central de Loterias Android"
)

git remote remove origin >nul 2>nul
git remote add origin "%REPO%"

echo.
echo Enviando TODA a estrutura, inclusive .github e app...
git push -u origin main --force

if errorlevel 1 (
  echo.
  echo O Git retornou erro. Leia a mensagem acima.
) else (
  echo.
  echo ============================================================
  echo ENVIO CONCLUIDO.
  echo Agora abra GitHub ^> Actions ^> COMPILAR APK CENTRAL LOTERIAS.
  echo ============================================================
)
echo.
pause
