@echo off
echo ========================================
echo  Fixing Deploy DLL Issues
echo ========================================
echo.

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64

set DEPLOY_DIR=D:\fritzing\release64\deploy
set QTDIR=C:\Qt\6.5.3\msvc2019_64

echo Checking and copying missing DLLs...
echo.

REM Kiểm tra và copy các Qt DLL nếu thiếu
echo Checking Qt DLLs...
if not exist "%DEPLOY_DIR%\Qt6SvgWidgets.dll" (
    echo Copying Qt6SvgWidgets.dll...
    copy "%QTDIR%\bin\Qt6SvgWidgets.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6SvgWidgets.dll" (echo   ✓ Qt6SvgWidgets.dll) else (echo   ✗ Failed to copy Qt6SvgWidgets.dll)
)

if not exist "%DEPLOY_DIR%\Qt6PrintSupport.dll" (
    echo Copying Qt6PrintSupport.dll...
    copy "%QTDIR%\bin\Qt6PrintSupport.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6PrintSupport.dll" (echo   ✓ Qt6PrintSupport.dll) else (echo   ✗ Failed to copy Qt6PrintSupport.dll)
)

if not exist "%DEPLOY_DIR%\Qt6OpenGLWidgets.dll" (
    echo Copying Qt6OpenGLWidgets.dll...
    copy "%QTDIR%\bin\Qt6OpenGLWidgets.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6OpenGLWidgets.dll" (echo   ✓ Qt6OpenGLWidgets.dll) else (echo   ✗ Failed to copy Qt6OpenGLWidgets.dll)
)

if not exist "%DEPLOY_DIR%\Qt6Widgets.dll" (
    echo Copying Qt6Widgets.dll...
    copy "%QTDIR%\bin\Qt6Widgets.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6Widgets.dll" (echo   ✓ Qt6Widgets.dll) else (echo   ✗ Failed to copy Qt6Widgets.dll)
)

if not exist "%DEPLOY_DIR%\Qt6Core.dll" (
    echo Copying Qt6Core.dll...
    copy "%QTDIR%\bin\Qt6Core.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6Core.dll" (echo   ✓ Qt6Core.dll) else (echo   ✗ Failed to copy Qt6Core.dll)
)

if not exist "%DEPLOY_DIR%\Qt6Gui.dll" (
    echo Copying Qt6Gui.dll...
    copy "%QTDIR%\bin\Qt6Gui.dll" "%DEPLOY_DIR%\" >nul 2>&1
    if exist "%DEPLOY_DIR%\Qt6Gui.dll" (echo   ✓ Qt6Gui.dll) else (echo   ✗ Failed to copy Qt6Gui.dll)
)

REM Copy Visual C++ Runtime DLLs
echo.
echo Checking Visual C++ Runtime DLLs...

set VCREDIST_DIR=%VCINSTALLDIR%redist\x64\Microsoft.VC143.CRT
if not exist "%VCREDIST_DIR%" (
    set VCREDIST_DIR=%VCINSTALLDIR%redist\x64\Microsoft.VC142.CRT
)
if not exist "%VCREDIST_DIR%" (
    set VCREDIST_DIR=%VCINSTALLDIR%..\..\..\Redist\MSVC\v143
)

if exist "%VCREDIST_DIR%\msvcp140.dll" (
    if not exist "%DEPLOY_DIR%\msvcp140.dll" (
        copy "%VCREDIST_DIR%\msvcp140.dll" "%DEPLOY_DIR%\" >nul 2>&1
        echo   ✓ msvcp140.dll
    )
)

if exist "%VCREDIST_DIR%\vcruntime140.dll" (
    if not exist "%DEPLOY_DIR%\vcruntime140.dll" (
        copy "%VCREDIST_DIR%\vcruntime140.dll" "%DEPLOY_DIR%\" >nul 2>&1
        echo   ✓ vcruntime140.dll
    )
)

if exist "%VCREDIST_DIR%\vcruntime140_1.dll" (
    if not exist "%DEPLOY_DIR%\vcruntime140_1.dll" (
        copy "%VCREDIST_DIR%\vcruntime140_1.dll" "%DEPLOY_DIR%\" >nul 2>&1
        echo   ✓ vcruntime140_1.dll
    )
)

REM Copy Qt platform plugin nếu thiếu
if not exist "%DEPLOY_DIR%\platforms\qwindows.dll" (
    echo.
    echo Creating platforms directory and copying qwindows.dll...
    if not exist "%DEPLOY_DIR%\platforms" mkdir "%DEPLOY_DIR%\platforms"
    copy "%QTDIR%\plugins\platforms\qwindows.dll" "%DEPLOY_DIR%\platforms\" >nul 2>&1
    if exist "%DEPLOY_DIR%\platforms\qwindows.dll" (echo   ✓ qwindows.dll) else (echo   ✗ Failed to copy qwindows.dll)
)

REM Kiểm tra lại tất cả DLL quan trọng
echo.
echo Verifying critical DLLs...
set MISSING=0
if not exist "%DEPLOY_DIR%\Qt6Core.dll" (echo   ✗ Qt6Core.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6Gui.dll" (echo   ✗ Qt6Gui.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6Widgets.dll" (echo   ✗ Qt6Widgets.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6Svg.dll" (echo   ✗ Qt6Svg.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6SvgWidgets.dll" (echo   ✗ Qt6SvgWidgets.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6PrintSupport.dll" (echo   ✗ Qt6PrintSupport.dll MISSING & set MISSING=1)
if not exist "%DEPLOY_DIR%\Qt6OpenGLWidgets.dll" (echo   ✗ Qt6OpenGLWidgets.dll MISSING & set MISSING=1)

if %MISSING%==0 (
    echo   ✓ All critical DLLs present
) else (
    echo.
    echo WARNING: Some DLLs are still missing!
)

echo.
echo ========================================
echo   Fix completed!
echo ========================================
echo.
echo Try running: %DEPLOY_DIR%\Fritzing.exe
echo.
pause

