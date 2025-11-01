@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64

echo Searching for clipper.cpp and clipper.hpp...
for /f "delims=" %%P in ('where /r "D:\Setup\clipper_ver6.4.2" clipper.cpp 2^>nul') do set CPP_FILE=%%P
for /f "delims=" %%H in ('where /r "D:\Setup\clipper_ver6.4.2" clipper.hpp 2^>nul') do set HPP_FILE=%%H

if not defined CPP_FILE (
    echo ERROR: clipper.cpp not found in D:\Setup\clipper_ver6.4.2
    pause
    exit /b 1
)

if not defined HPP_FILE (
    echo ERROR: clipper.hpp not found in D:\Setup\clipper_ver6.4.2
    pause
    exit /b 1
)

echo Found clipper.cpp: %CPP_FILE%
echo Found clipper.hpp: %HPP_FILE%

for %%F in ("%CPP_FILE%") do set CPP_DIR=%%~dpF
for %%F in ("%HPP_FILE%") do set HPP_DIR=%%~dpF

cd /d "%CPP_DIR%"
echo.
echo Cleaning old files...
del /f /q polyclipping.lib clipper.obj 2>nul

echo.
echo Compiling clipper.cpp with /MD /Zl...
cl /nologo /c /O2 /EHsc /MD /Zl "clipper.cpp" /I "%HPP_DIR%"
if errorlevel 1 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo.
echo Creating polyclipping.lib...
lib /nologo /OUT:polyclipping.lib clipper.obj
if errorlevel 1 (
    echo ERROR: Library creation failed!
    pause
    exit /b 1
)

echo.
echo Creating directories if needed...
if not exist "D:\fritzing\Clipper1-6.4.2\include\polyclipping" mkdir "D:\fritzing\Clipper1-6.4.2\include\polyclipping"
if not exist "D:\fritzing\Clipper1-6.4.2\lib" mkdir "D:\fritzing\Clipper1-6.4.2\lib"

echo.
echo Copying files...
copy /Y "%HPP_FILE%" "D:\fritzing\Clipper1-6.4.2\include\polyclipping\clipper.hpp" >nul
copy /Y "polyclipping.lib" "D:\fritzing\Clipper1-6.4.2\lib\polyclipping.lib" >nul

echo.
echo Done! polyclipping.lib rebuilt with /MD flag.
echo.
pause

