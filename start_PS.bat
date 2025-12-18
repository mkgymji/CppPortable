@echo off
REM =====================================================
REM  Portable C/C++ vyvojove prostredi (bez admin prav)
REM =====================================================

REM ---------------------------------------------
REM 1) Kandidat A: adresar, odkud byl skript spusten
REM ---------------------------------------------
set DEV_ROOT=%~dp0
if "%DEV_ROOT:~-1%"=="\" set DEV_ROOT=%DEV_ROOT:~0,-1%

REM ---------------------------------------------
REM 2) Overeni struktury v kandidatovi A
REM ---------------------------------------------
if exist "%DEV_ROOT%\compiler\bin" goto DEV_OK

REM ---------------------------------------------
REM 3) Kandidat B: %USERPROFILE%\CppPortable
REM ---------------------------------------------
set DEV_ROOT=%USERPROFILE%\CppPortable

REM ---------------------------------------------
REM 4) Overeni struktury v kandidatovi B
REM ---------------------------------------------
if exist "%DEV_ROOT%\compiler\bin" goto DEV_OK

REM ---------------------------------------------
REM 5) Zadna varianta neprosla -> chyba
REM ---------------------------------------------
echo CHYBA: Nenalezeno portable vyvojove prostredi.
echo.
echo Zkousene cesty:
echo   - adresar, odkud byl spusten start_dev.bat
echo   - %USERPROFILE%\CppPortable
echo.
echo Ocekavana struktura:
echo   compiler\bin
echo   cmake\bin
echo   ninja\
echo   vscode\
echo.
pause
exit /b 1

REM ---------------------------------------------
REM 6) Prostredi nalezeno
REM ---------------------------------------------
:DEV_OK

REM Nastaveni PATH jen pro tento proces
set PATH=%DEV_ROOT%\compiler\bin;%DEV_ROOT%\cmake\bin;%DEV_ROOT%\ninja;%PATH%

echo ============================================
echo  Portable C/C++ vyvojove prostredi
echo ============================================
echo  Root: %DEV_ROOT%
echo ============================================
echo.

echo Pouzity g++:
where.exe g++
g++ --version
echo.

echo Pouzity cmake:
where.exe cmake
cmake --version
echo.

echo Pouzity ninja:
where.exe ninja
ninja --version
echo.

echo ============================================
echo  Spoustim Power Shell v adresáři s nultým projektem
echo ============================================
echo.
cd .\projects\00uvod-cmake
powershell.exe 