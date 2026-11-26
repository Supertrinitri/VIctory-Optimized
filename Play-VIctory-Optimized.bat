@echo off
setlocal
cd /d "%~dp0"
title VIctory-Optimized - Supertrinitri
echo ========================================
echo VIctory-Optimized v0.1.0-alpha
echo Maintainer: Supertrinitri
echo Xbox Series X - 720p Performance Preset
echo ========================================
set "VICTORY_D3D12_WARP="
set "VICTORY_D3D12_DEBUG="
set "VICTORY_D3D12_DRED="
set "VICTORY_GPU_TIMING="
set "VICTORY_WINDOW_UPLOAD=1"
set "VICTORY_WAVE_WIDE="
set "VICTORY_INPLACE="
set "VICTORY_CAPTURE_WORLD="
set "VICTORY_TARGET_SIZES="
set "VICTORY_TRACE_SCENE_DEPTH="
set "VICTORY_ASK_ONCE=1"
set "VICTORY_ASYNC_SUBMIT=1"
set "VICTORY_BACK_OWN_VIEW=1"
set "VICTORY_CARD_BUFFERS_MB=512"
set "VICTORY_CARD_BUFFERS_MIN_KB=64"
set "VICTORY_CARD_HASH_LEN=1"
set "VICTORY_CARD_CHANGED_LIST=1"
set "VICTORY_CARD_REHASH_RUNS=1"
set "VICTORY_CARD_WINDOWS_MB=512"
set "VICTORY_COPY_PLAIN=1"
set "VICTORY_DISPLAY_MODE=1280x720"
set "VICTORY_DSTORAGE_READERS=4"
set "VICTORY_INDIRECT_GATHER=1"
set "VICTORY_INDIRECT_WINDOW=1"
set "VICTORY_JOIN_COPIES=1"
set "VICTORY_JOIN_PARTS=1"
set "VICTORY_KEEP_SNAPSHOTS=0"
set "VICTORY_LATE_WAIT=3"
set "VICTORY_LATE_WAIT_LISTS=64"
set "VICTORY_LEVELS_ON_DEMAND=1"
set "VICTORY_LOG=info"
set "VICTORY_LOW_GRAPHICS=0"
set "VICTORY_MEMORY_MAP=0"
set "VICTORY_MERGE_GAP=0"
set "VICTORY_MERGE_RUNS=4096"
set "VICTORY_QUEUE2=1"
set "VICTORY_RELAY=2"
set "VICTORY_RESOLUTION=1280x720"
set "VICTORY_SHADER_OPT=63"
set "VICTORY_SNAPSHOT_POOL_MB=64"
set "VICTORY_STAGING_POOL=0"
set "VICTORY_STAGING_POOL_MB=32"
set "VICTORY_TEXTURE_BACK=1"
set "VICTORY_TEXTURE_NO_WAIT=1"
set "VICTORY_WIDE_BACK=1"
set "VICTORY_WIDE_REFRESH=1"
set "VICTORY_WINDOW_KB=512"
set "VICTORY_WINDOW_TAILS=1"

set "VICTORY_DATA_DIR=%LOCALAPPDATA%\VIctory-Optimized\data"
set "VICTORY_CACHE_DIR=%LOCALAPPDATA%\VIctory-Optimized\cache"

set "GAME_EXE=%~1"
if not defined GAME_EXE (
    set /p "GAME_EXE=Enter the full path to game_scarlett_master.exe: "
)

set "GAME_EXE=%GAME_EXE:"=%"

if not exist "%GAME_EXE%" (
    echo ERROR: Game executable not found.
    pause
    exit /b 1
)

if not exist "%~dp0victory.exe" (
    echo ERROR: victory.exe not found.
    pause
    exit /b 1
)

if not exist "%VICTORY_DATA_DIR%" mkdir "%VICTORY_DATA_DIR%"
if not exist "%VICTORY_CACHE_DIR%" mkdir "%VICTORY_CACHE_DIR%"

echo Starting VIctory-Optimized...
echo Resolution: 1280x720
echo Log: %VICTORY_DATA_DIR%\victory.log

"%~dp0victory.exe" run "%GAME_EXE%" --console series-x --execute > "%VICTORY_DATA_DIR%\victory.log" 2>&1

set "RESULT=%ERRORLEVEL%"
echo VIctory exited with code %RESULT%.
pause
exit /b %RESULT%
