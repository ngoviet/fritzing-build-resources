@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64

REM Tìm Qt và thêm vào PATH (ưu tiên msvc2022_64, fallback msvc2019_64)
set QT_FOUND=0
if exist "C:\Qt\6.5.10\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.10\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.10 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.9\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.9\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.9 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.8\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.8\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.8 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.7\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.7\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.7 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.6\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.6\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.6 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.5\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.5\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.5 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.4\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.4\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.4 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.3\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.3\msvc2022_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.3 (msvc2022_64)
)
REM Fallback: thử msvc2019_64 (tương thích với MSVC 2022)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.10\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.10\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.10 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.9\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.9\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.9 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.8\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.8\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.8 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.7\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.7\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.7 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.6\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.6\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.6 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.5\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.5\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.5 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.4\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.4\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.4 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.3\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%"
    set QT_FOUND=1
    echo Using Qt 6.5.3 (msvc2019_64 - compatible with MSVC 2022)
)

if %QT_FOUND%==0 (
    echo ERROR: Qt not found! Please check your Qt installation.
    pause
    exit /b 1
)

cd /d D:\fritzing\fritzing-app
echo.
echo Cleaning previous build...
del /q .qmake.cache .qmake.stash Makefile* 2>nul
nmake clean 2>nul
echo.
echo Running qmake with CLIPPER1...
qmake phoenix.pro CLIPPER1=D:/fritzing/Clipper1-6.4.2
if errorlevel 1 (
    echo ERROR: qmake failed!
    pause
    exit /b 1
)
echo.
echo Building Fritzing (this may take a while)...
nmake release
if errorlevel 1 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)
echo.
echo Build completed successfully!
if exist "..\release64\Fritzing.exe" (
    echo.
    echo SUCCESS: Fritzing.exe created at ..\release64\Fritzing.exe
) else (
    echo.
    echo WARNING: Fritzing.exe not found in expected location.
)
pause

