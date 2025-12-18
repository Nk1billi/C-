@echo off
REM RamsProject Build Script - Portable (uses relative paths)
REM Works from any location: just run from project root
REM Requires: MSYS2 UCRT64 shell with g++ installed

setlocal enabledelayedexpansion

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0

echo.
echo ================================================
echo RamsProject C++ Build and Run
echo ================================================
echo.

echo [1/4] Checking g++ version...
g++ --version | findstr /R ".*" | head -1
if errorlevel 1 (
    echo ERROR: g++ not found. Install MSYS2 with MinGW-w64 toolchain
    exit /b 1
)
echo.

echo [2/4] Compiling project...
if not exist "%SCRIPT_DIR%bin" mkdir "%SCRIPT_DIR%bin"

cd /d "%SCRIPT_DIR%"
g++ -std=c++17 -Wall -Wextra -o bin/main.exe ^
  src/main.cpp ^
  src/Prototype.cpp ^
  src/Simulator.cpp ^
  src/Competition.cpp

if errorlevel 1 (
    echo Compilation FAILED
    exit /b 1
)
echo OK - Compilation successful!
echo.

echo [3/4] Checking executable...
if exist "%SCRIPT_DIR%bin\main.exe" (
    for %%F in ("%SCRIPT_DIR%bin\main.exe") do (
        echo %%F size: %%~zF bytes
    )
    echo OK - Binary created
) else (
    echo ERROR - Binary NOT found
    exit /b 1
)
echo.

echo [4/4] Running program...
echo ================================================
"%SCRIPT_DIR%bin\main.exe"
echo ================================================
echo.
echo OK - Done! Executable is at: bin/main.exe
