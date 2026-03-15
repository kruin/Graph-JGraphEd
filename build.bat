@echo off
setlocal

if exist out rmdir /s /q out
mkdir out

dir /s /b *.java > sources.txt

javac -encoding UTF-8 -d out @sources.txt
if errorlevel 1 (
    echo.
    echo BUILD FAILED
    exit /b 1
)

echo.
echo BUILD OK
echo Classes are in out\
endlocal