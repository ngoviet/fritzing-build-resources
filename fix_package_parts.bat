@echo off
echo ========================================
echo  Fixing Package - Adding fritzing-parts
echo ========================================
echo.

set PACKAGE_DIR=D:\fritzing\release64\package
set PARTS_SOURCE=D:\fritzing\fritzing-parts

if not exist "%PARTS_SOURCE%" (
    echo ERROR: fritzing-parts repository not found at %PARTS_SOURCE%
    echo.
    echo Please clone fritzing-parts repository first:
    echo   git clone https://github.com/fritzing/fritzing-parts.git D:\fritzing\fritzing-parts
    pause
    exit /b 1
)

echo Copying fritzing-parts to package...
if exist "%PACKAGE_DIR%\fritzing-parts" (
    echo Removing old fritzing-parts directory...
    rmdir /s /q "%PACKAGE_DIR%\fritzing-parts"
)

echo.
echo Copying fritzing-parts (this may take a while)...
xcopy /E /I /Q /Y "%PARTS_SOURCE%\*" "%PACKAGE_DIR%\fritzing-parts\" >nul

if not exist "%PACKAGE_DIR%\fritzing-parts" (
    echo ERROR: Failed to copy fritzing-parts
    pause
    exit /b 1
)

echo   ✓ fritzing-parts copied successfully

echo.
echo Removing .git directory to reduce size (not needed for runtime)...
if exist "%PACKAGE_DIR%\fritzing-parts\.git" (
    rmdir /s /q "%PACKAGE_DIR%\fritzing-parts\.git"
    echo   ✓ Removed .git directory
)

echo.
echo Checking if parts.db exists...
if exist "%PACKAGE_DIR%\fritzing-parts\parts.db" (
    echo   ✓ parts.db found
) else (
    echo   ⚠ parts.db not found - Fritzing will create it on first run
)

echo.
echo Updating package...
cd /d "%PACKAGE_DIR%\.."
if exist "Fritzing-1.0.6-Windows-x64.zip" del "Fritzing-1.0.6-Windows-x64.zip"

REM Try to use 7z if available
where 7z >nul 2>&1
if %errorLevel%==0 (
    echo Creating updated ZIP archive with 7-Zip...
    7z a -tzip "Fritzing-1.0.6-Windows-x64.zip" "package\*" >nul
) else (
    echo Creating updated ZIP archive with PowerShell...
    powershell -Command "Compress-Archive -Path 'package\*' -DestinationPath 'Fritzing-1.0.6-Windows-x64.zip' -Force" >nul 2>&1
)

if exist "Fritzing-1.0.6-Windows-x64.zip" (
    for %%A in ("Fritzing-1.0.6-Windows-x64.zip") do set ZIP_SIZE=%%~zA
    echo   ✓ Updated ZIP archive created
    echo   Archive size: %ZIP_SIZE% bytes
) else (
    echo   ⚠ ZIP archive update failed - you can manually create it
)

echo.
echo ========================================
echo    Package fixed successfully!
echo ========================================
echo.
echo fritzing-parts has been added to the package.
echo The package is ready to distribute.
echo.
pause

