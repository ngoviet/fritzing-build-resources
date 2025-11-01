@echo off
echo ========================================
echo  Rebuilding Complete Package
echo ========================================
echo.

set PACKAGE_DIR=D:\fritzing\release64\package
set DEPLOY_DIR=D:\fritzing\release64\deploy

echo Step 1: Removing old package and ZIP...
if exist "%PACKAGE_DIR%" rmdir /s /q "%PACKAGE_DIR%"
if exist "D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip" del "D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip"
mkdir "%PACKAGE_DIR%"

echo.
echo Step 2: Copying all files from deploy...
xcopy /E /I /Q /Y "%DEPLOY_DIR%\*" "%PACKAGE_DIR%\" >nul

echo.
echo Step 3: Verifying resources/bins exists...
if not exist "%PACKAGE_DIR%\resources\bins" (
    echo   ✗ resources/bins MISSING! Copying from source...
    if not exist "%PACKAGE_DIR%\resources" mkdir "%PACKAGE_DIR%\resources"
    xcopy /E /I /Q /Y "D:\fritzing\fritzing-app\resources\bins" "%PACKAGE_DIR%\resources\bins\" >nul
    if exist "%PACKAGE_DIR%\resources\bins" (
        echo   ✓ resources/bins copied
    ) else (
        echo   ✗ Failed to copy resources/bins
    )
) else (
    echo   ✓ resources/bins exists
)

echo.
echo Step 4: Checking for core.fzb...
if exist "%PACKAGE_DIR%\resources\bins\core.fzb" (
    echo   ✓ core.fzb found
) else (
    echo   ⚠ core.fzb not found in package
    if exist "D:\fritzing\fritzing-app\resources\bins\core.fzb" (
        echo   Copying core.fzb from source...
        copy "D:\fritzing\fritzing-app\resources\bins\core.fzb" "%PACKAGE_DIR%\resources\bins\" >nul
        if exist "%PACKAGE_DIR%\resources\bins\core.fzb" (
            echo   ✓ core.fzb copied
        )
    )
)

echo.
echo Step 5: Verifying fritzing-parts...
if not exist "%PACKAGE_DIR%\fritzing-parts" (
    echo   ✗ fritzing-parts MISSING! Copying...
    if exist "D:\fritzing\fritzing-parts" (
        xcopy /E /I /Q /Y /EXCLUDE:exclude.txt "D:\fritzing\fritzing-parts\*" "%PACKAGE_DIR%\fritzing-parts\" >nul 2>&1
        if exist "%PACKAGE_DIR%\fritzing-parts\.git" rmdir /s /q "%PACKAGE_DIR%\fritzing-parts\.git"
        if exist "%PACKAGE_DIR%\fritzing-parts" (
            echo   ✓ fritzing-parts copied
        ) else (
            echo   ✗ Failed to copy fritzing-parts
        )
    ) else (
        echo   ✗ fritzing-parts source not found at D:\fritzing\fritzing-parts
    )
) else (
    echo   ✓ fritzing-parts exists
)

echo.
echo Step 6: Creating ZIP archive...
cd /d "D:\fritzing\release64"
where 7z >nul 2>&1
if %errorLevel%==0 (
    echo Using 7-Zip...
    7z a -tzip "Fritzing-1.0.6-Windows-x64.zip" "package\*" >nul
) else (
    echo Using PowerShell compression...
    powershell -Command "Compress-Archive -Path 'package\*' -DestinationPath 'Fritzing-1.0.6-Windows-x64.zip' -Force" >nul 2>&1
)

if exist "Fritzing-1.0.6-Windows-x64.zip" (
    for %%A in ("Fritzing-1.0.6-Windows-x64.zip") do (
        set /a SIZE_MB=%%~zA/1048576
        echo   ✓ ZIP archive created: Fritzing-1.0.6-Windows-x64.zip
        echo   Size: !SIZE_MB! MB
    )
) else (
    echo   ✗ Failed to create ZIP archive
)

echo.
echo Step 7: Final verification...
set ERRORS=0
if not exist "%PACKAGE_DIR%\Fritzing.exe" (echo   ✗ Fritzing.exe MISSING & set ERRORS=1)
if not exist "%PACKAGE_DIR%\resources\bins" (echo   ✗ resources/bins MISSING & set ERRORS=1)
if not exist "%PACKAGE_DIR%\fritzing-parts" (echo   ✗ fritzing-parts MISSING & set ERRORS=1)
if not exist "%PACKAGE_DIR%\Qt6Core.dll" (echo   ✗ Qt DLLs MISSING & set ERRORS=1)

if %ERRORS%==0 (
    echo   ✓ All critical components verified
) else (
    echo   ✗ Some components are missing!
)

echo.
echo ========================================
echo    Package rebuild completed!
echo ========================================
echo.
pause

