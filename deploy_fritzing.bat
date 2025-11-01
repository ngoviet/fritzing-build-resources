@echo off
echo ========================================
echo  Fritzing Deployment Script
echo ========================================
echo.

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64

REM Tìm Qt và thêm vào PATH
set QT_FOUND=0
if exist "C:\Qt\6.5.10\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.10\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.10\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.10 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.9\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.9\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.9\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.9 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.8\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.8\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.8\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.8 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.7\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.7\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.7\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.7 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.6\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.6\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.6\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.6 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.5\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.5\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.5\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.5 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.4\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.4\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.4\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.4 (msvc2022_64)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.3\msvc2022_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.3\msvc2022_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.3\msvc2022_64"
    set QT_FOUND=1
    echo Using Qt 6.5.3 (msvc2022_64)
)
REM Fallback: thử msvc2019_64
if %QT_FOUND%==0 if exist "C:\Qt\6.5.10\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.10\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.10\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.10 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.9\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.9\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.9\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.9 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.8\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.8\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.8\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.8 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.7\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.7\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.7\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.7 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.6\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.6\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.6\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.6 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.5\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.5\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.5\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.5 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.4\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.4\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.4\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.4 (msvc2019_64 - compatible with MSVC 2022)
)
if %QT_FOUND%==0 if exist "C:\Qt\6.5.3\msvc2019_64\bin\qmake.exe" (
    set "PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%"
    set "QTDIR=C:\Qt\6.5.3\msvc2019_64"
    set QT_FOUND=1
    echo Using Qt 6.5.3 (msvc2019_64 - compatible with MSVC 2022)
)

if %QT_FOUND%==0 (
    echo ERROR: Qt not found! Please check your Qt installation.
    pause
    exit /b 1
)

set EXE_PATH=D:\fritzing\release64\Fritzing.exe
if not exist "%EXE_PATH%" (
    echo ERROR: Fritzing.exe not found at %EXE_PATH%
    echo Please build Fritzing first using rebuild_fritzing_clipper.bat
    pause
    exit /b 1
)

set DEPLOY_DIR=D:\fritzing\release64\deploy
echo.
echo Removing old deploy directory...
if exist "%DEPLOY_DIR%" rmdir /s /q "%DEPLOY_DIR%"
mkdir "%DEPLOY_DIR%"

echo.
echo Copying Fritzing.exe...
copy "%EXE_PATH%" "%DEPLOY_DIR%\Fritzing.exe"

echo.
echo Running windeployqt to copy Qt DLLs and plugins...
windeployqt --release --qmldir . "%DEPLOY_DIR%\Fritzing.exe"
if errorlevel 1 (
    echo WARNING: windeployqt failed, copying Qt DLLs manually...
    REM Copy Qt DLLs manually
    copy "%QTDIR%\bin\Qt6Core.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Gui.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Widgets.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Network.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Svg.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6SvgWidgets.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Xml.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6PrintSupport.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "%QTDIR%\bin\Qt6Sql.dll" "%DEPLOY_DIR%\" >nul 2>&1
    
    REM Copy Qt plugins
    if not exist "%DEPLOY_DIR%\platforms" mkdir "%DEPLOY_DIR%\platforms"
    copy "%QTDIR%\plugins\platforms\qwindows.dll" "%DEPLOY_DIR%\platforms\" >nul 2>&1
    
    if not exist "%DEPLOY_DIR%\imageformats" mkdir "%DEPLOY_DIR%\imageformats"
    copy "%QTDIR%\plugins\imageformats\qjpeg.dll" "%DEPLOY_DIR%\imageformats\" >nul 2>&1
    copy "%QTDIR%\plugins\imageformats\qsvg.dll" "%DEPLOY_DIR%\imageformats\" >nul 2>&1
    
    if not exist "%DEPLOY_DIR%\sqldrivers" mkdir "%DEPLOY_DIR%\sqldrivers"
    copy "%QTDIR%\plugins\sqldrivers\qsqlite.dll" "%DEPLOY_DIR%\sqldrivers\" >nul 2>&1
    
    if not exist "%DEPLOY_DIR%\printsupport" mkdir "%DEPLOY_DIR%\printsupport"
    copy "%QTDIR%\plugins\printsupport\windowsprintersupport.dll" "%DEPLOY_DIR%\printsupport\" >nul 2>&1
)

echo.
echo Copying dependency DLLs...
REM Copy libgit2
if exist "D:\fritzing\libgit2\build64\Release\git2.dll" (
    copy "D:\fritzing\libgit2\build64\Release\git2.dll" "%DEPLOY_DIR%\" >nul 2>&1
    echo Copied git2.dll
)

REM Copy quazip (try both bin and lib directories)
if exist "D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\quazip1-qt6.dll" (
    copy "D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\quazip1-qt6.dll" "%DEPLOY_DIR%\" >nul 2>&1
    echo Copied quazip1-qt6.dll (from bin)
) else if exist "D:\fritzing\quazip-6.5.3-1.4intuisphere\lib\quazip1-qt6.dll" (
    copy "D:\fritzing\quazip-6.5.3-1.4intuisphere\lib\quazip1-qt6.dll" "%DEPLOY_DIR%\" >nul 2>&1
    echo Copied quazip1-qt6.dll (from lib)
) else if exist "D:\fritzing\release64\quazip1-qt6.dll" (
    copy "D:\fritzing\release64\quazip1-qt6.dll" "%DEPLOY_DIR%\" >nul 2>&1
    echo Copied quazip1-qt6.dll (from release64)
) else (
    echo WARNING: quazip1-qt6.dll not found!
)

REM Copy Qt6Core5Compat.dll (Qt 5 Compatibility)
if exist "%QTDIR%\bin\Qt6Core5Compat.dll" (
    copy "%QTDIR%\bin\Qt6Core5Compat.dll" "%DEPLOY_DIR%\" >nul 2>&1
    echo Copied Qt6Core5Compat.dll
)

REM Copy zlib (required by quazip)
if exist "D:\fritzing\zlib\bin\zlib1.dll" (
    copy "D:\fritzing\zlib\bin\zlib1.dll" "%DEPLOY_DIR%\" >nul 2>&1
    copy "D:\fritzing\zlib\bin\zlib1.dll" "%DEPLOY_DIR%\z.dll" >nul 2>&1
    echo Copied zlib1.dll and z.dll
) else (
    echo WARNING: zlib1.dll not found!
)

echo.
echo Copying resources...
cd /d D:\fritzing\fritzing-app
xcopy /E /I /Q translations "%DEPLOY_DIR%\translations" >nul 2>&1
xcopy /E /I /Q sketches "%DEPLOY_DIR%\sketches" >nul 2>&1
xcopy /E /I /Q help "%DEPLOY_DIR%\help" >nul 2>&1
xcopy /E /I /Q resources "%DEPLOY_DIR%\resources" >nul 2>&1

echo.
echo Copying documentation...
copy README.md "%DEPLOY_DIR%\" >nul 2>&1
copy INSTALL.txt "%DEPLOY_DIR%\" >nul 2>&1
copy LICENSE.GPL3 "%DEPLOY_DIR%\" >nul 2>&1
copy LICENSE.CC-BY-SA "%DEPLOY_DIR%\" >nul 2>&1

echo.
echo Cleaning translation files...
del "%DEPLOY_DIR%\translations\*.ts" >nul 2>&1

echo.
echo ========================================
echo    Deployment completed successfully!
echo ========================================
echo.
echo Fritzing has been deployed to: %DEPLOY_DIR%
echo.
echo You can now run Fritzing by executing: %DEPLOY_DIR%\Fritzing.exe
echo.
pause

