@echo off
title VERIFICAR CENTRAL LOTERIAS
cd /d "%~dp0"
echo ============================================================
echo VERIFICANDO ESTRUTURA DO PROJETO
echo ============================================================
set ERRO=0

call :check ".github\workflows\build-apk.yml"
call :check "app\build.gradle.kts"
call :check "app\src\main\AndroidManifest.xml"
call :check "app\src\main\java\com\centralloterias\app\MainActivity.kt"
call :check "app\src\main\assets\index.html"
call :check "build.gradle.kts"
call :check "settings.gradle.kts"
call :check "gradle.properties"

echo.
if "%ERRO%"=="0" (
  echo ESTRUTURA COMPLETA - PODE SUBIR PARA O GITHUB.
) else (
  echo ESTRUTURA INCOMPLETA - NAO SUBA.
)
echo.
pause
exit /b

:check
if exist %1 (
  echo [OK] %~1
) else (
  echo [FALTA] %~1
  set ERRO=1
)
exit /b
