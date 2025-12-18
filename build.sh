#!/bin/bash
# RamsProject Build Script - Portable (uses relative paths)
# Works from any location: just run from project root

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "================================================"
echo "RamsProject C++ Build and Run"
echo "================================================"
echo ""

echo "[1/4] Checking g++ version..."
g++ --version | head -1
echo ""

echo "[2/4] Compiling project..."
mkdir -p bin
g++ -std=c++17 -Wall -Wextra -o bin/main.exe \
  src/main.cpp \
  src/Prototype.cpp \
  src/Simulator.cpp \
  src/Competition.cpp

echo "✓ Compilation successful!"
echo ""

echo "[3/4] Checking executable..."
if [ -f bin/main.exe ]; then
  ls -lh bin/main.exe
  echo "✓ Binary created"
else
  echo "✗ Binary NOT found!"
  exit 1
fi
echo ""

echo "[4/4] Running program..."
echo "================================================"
./bin/main.exe
echo "================================================"
echo ""
echo "✓ Done! Executable is at: bin/main.exe"
