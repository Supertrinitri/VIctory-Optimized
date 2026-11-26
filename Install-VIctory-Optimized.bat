@echo off
setlocal
cd /d "%~dp0"
title VIctory-Optimized Installer

echo ========================================
echo VIctory-Optimized - Automatic Installer
echo Maintainer: Supertrinitri
echo ========================================

where git >nul 2>&1
if errorlevel 1 (
    echo ERROR: Install Git from https://git-scm.com/
    goto failed
)

where cargo >nul 2>&1
if errorlevel 1 (
    echo ERROR: Install Rust from https://rustup.rs/
    goto failed
)

where rustc >nul 2>&1
if errorlevel 1 goto failed

set "BUILD_DIR=%~dp0build-source"
set "PATCH=%~dp0VIctory-Optimized-v0.1.0-alpha.patch"

if not exist "%PATCH%" (
    echo ERROR: Optimization patch not found.
    goto failed
)

if exist "%BUILD_DIR%" (
    echo ERROR: build-source already exists.
    echo Rename that folder before retrying.
    goto failed
)

echo [1/6] Downloading compatible source...
git clone https://github.com/fxceless/victory-gta6.git "%BUILD_DIR%"
if errorlevel 1 goto failed

cd /d "%BUILD_DIR%"

echo [2/6] Selecting compatible commit...
git checkout --detach 32b31f7
if errorlevel 1 goto failed

echo [3/6] Checking optimization patch...
git apply --check "%PATCH%"
if errorlevel 1 goto failed

echo [4/6] Applying optimizations...
git apply "%PATCH%"
if errorlevel 1 goto failed

echo [5/6] Compiling VIctory-Optimized...
cargo build --locked --profile diag -p victory --features diagnostics
if errorlevel 1 goto failed

echo [6/6] Preparing executable...
copy /Y "target\diag\victory.exe" "%~dp0victory.exe" >nul
if errorlevel 1 goto failed

cd /d "%~dp0"

echo ========================================
echo Installation completed successfully.
echo Run Play-VIctory-Optimized.bat to play.
echo ========================================
pause
exit /b 0

:failed
echo.
echo Installation failed.
echo Review the error messages above.
pause
exit /b 1
