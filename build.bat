@echo off
setlocal

if exist out rmdir /s /q out
mkdir out

dir /s /b *.java > sources.txt

javac -Xmaxerrs 500 -encoding UTF-8 -d out @sources.txt
if errorlevel 1 (
    echo.
    echo BUILD FAILED
    exit /b 1
)

if exist images xcopy images out\images /E /I /Y >nul
if exist help xcopy help out\help /E /I /Y >nul

echo.
echo BUILD OK
echo Classes and resources are in out\
endlocal