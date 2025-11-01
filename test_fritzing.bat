@echo off
echo ========================================
echo  Testing Fritzing Deployment
echo ========================================
echo.

set DEPLOY_DIR=D:\fritzing\release64\deploy
set QTDIR=C:\Qt\6.5.3\msvc2019_64

cd /d %DEPLOY_DIR%

echo Current directory: %CD%
echo.

echo Checking critical DLLs...
if not exist "Qt6Core.dll" (
    echo [MISSING] Qt6Core.dll - Copying...
    copy "%QTDIR%\bin\Qt6Core.dll" . >nul 2>&1
)
if not exist "Qt6Gui.dll" (
    echo [MISSING] Qt6Gui.dll - Copying...
    copy "%QTDIR%\bin\Qt6Gui.dll" . >nul 2>&1
)
if not exist "Qt6Widgets.dll" (
    echo [MISSING] Qt6Widgets.dll - Copying...
    copy "%QTDIR%\bin\Qt6Widgets.dll" . >nul 2>&1
)
if not exist "Qt6Svg.dll" (
    echo [MISSING] Qt6Svg.dll - Copying...
    copy "%QTDIR%\bin\Qt6Svg.dll" . >nul 2>&1
)
if not exist "Qt6SvgWidgets.dll" (
    echo [MISSING] Qt6SvgWidgets.dll - Copying...
    copy "%QTDIR%\bin\Qt6SvgWidgets.dll" . >nul 2>&1
)
if not exist "Qt6PrintSupport.dll" (
    echo [MISSING] Qt6PrintSupport.dll - Copying...
    copy "%QTDIR%\bin\Qt6PrintSupport.dll" . >nul 2>&1
)
if not exist "Qt6OpenGLWidgets.dll" (
    echo [MISSING] Qt6OpenGLWidgets.dll - Copying...
    copy "%QTDIR%\bin\Qt6OpenGLWidgets.dll" . >nul 2>&1
)
if not exist "Qt6Network.dll" (
    echo [MISSING] Qt6Network.dll - Copying...
    copy "%QTDIR%\bin\Qt6Network.dll" . >nul 2>&1
)
if not exist "Qt6Xml.dll" (
    echo [MISSING] Qt6Xml.dll - Copying...
    copy "%QTDIR%\bin\Qt6Xml.dll" . >nul 2>&1
)

echo.
echo Listing all Qt DLLs:
dir Qt6*.dll /b

echo.
echo Testing Fritzing.exe...
echo.
if exist "Fritzing.exe" (
    echo Attempting to run Fritzing.exe from: %CD%
    echo.
    start "" "Fritzing.exe"
    timeout /t 3 >nul
    echo.
    echo If Fritzing window opened, deployment is successful!
    echo If you see DLL errors, please check the error message.
) else (
    echo ERROR: Fritzing.exe not found!
)

echo.
pause

