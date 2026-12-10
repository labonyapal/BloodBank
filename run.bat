@echo off
REM Compile and run the Blood Bank Management System (Windows)
cd /d "%~dp0"
if exist build\classes rmdir /s /q build\classes
mkdir build\classes
if not exist build mkdir build
setlocal EnableDelayedExpansion
(for /r src %%f in (*.java) do (set "f=%%f" & echo "!f:\=/!")) > build\sources.txt
endlocal
javac -encoding UTF-8 -nowarn -d build\classes -cp "lib/*" @build\sources.txt || exit /b 1
copy /y src\*.png build\classes >nul
copy /y src\*.PNG build\classes >nul
java -cp "build/classes;lib/*" login
