@echo off
setlocal
echo ==================================================
echo      MyVideoDownload Build Script (v1.0)
echo ==================================================
echo.

:: 1. Cleanup
echo [1/4] Cleaning up previous builds...
if exist "dist" rmdir /s /q "dist"
if exist "build" rmdir /s /q "build"
if exist "Output" rmdir /s /q "Output"
echo Done.
echo.

:: 2. Dependencies
echo [2/4] Installing requirements...
python -m pip install -r MyVideoDownload\requirements.txt
echo Done.
echo.

:: 3. PyInstaller
echo [3/4] Building Portable EXE with PyInstaller...
:: Using --windowed to hide console
:: Using --onedir for faster startup and easier debugging, wrapped in installer anyway
python -m PyInstaller --noconfirm --onedir --windowed --name "MyVideoDownload" --icon "icon_video.ico" --add-data "icon_video.ico;." --add-data "icon_video.png;." MyVideoDownload\myvideodownload\__main__.py
echo.
if errorlevel 1 (
    echo Error during PyInstaller build!
    pause
    exit /b 1
)
echo Portable build created in dist\MyVideoDownload
echo.

:: 4. Inno Setup
echo [4/4] Building Installer with Inno Setup...
set "ISCC=C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
if exist "%ISCC%" (
    "%ISCC%" "installer.iss"
    if errorlevel 1 (
        echo Error during Inno Setup build!
        pause
        exit /b 1
    )
    echo Installer created in Output folder!
) else (
    echo WARNING: Inno Setup compiler (ISCC.exe) not found at expected path.
    echo Please install Inno Setup 6 or run installer.iss manually.
)

echo.
echo ==================================================
echo         BUILD SUCCESSFUL
echo ==================================================
echo Portable: dist\MyVideoDownload
echo Installer: Output\MyVideoDownload_Setup_v1.0.0.exe
echo.
pause
