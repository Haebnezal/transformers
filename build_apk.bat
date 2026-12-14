@echo off
chcp 65001 >nul
echo ============================================================
echo   Transformers: Dark of the Moon HD - Android 17 APK Builder
echo ============================================================
echo.
where gradle >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Gradle was not found in PATH.
    echo Open this folder in Android Studio OR upload its contents to GitHub
    echo so GitHub Actions builds the APKs automatically in the cloud!
    pause
    exit /b 1
)

echo [1/2] Building Universal APK (Android 8 to Android 17+, targetSdk=37)...
call gradle assembleDebug -PappMinSdk=26 --no-daemon
if %errorlevel% neq 0 (
    echo [ERROR] Build failed! Check ANDROID_HOME and API 37 SDK installation.
    pause
    exit /b 1
)
if not exist "dist-apks" mkdir dist-apks
copy /Y "app\build\outputs\apk\debug\app-debug.apk" "dist-apks\Transformers-DOTM-HD-Universal-A8-to-A17.apk" >nul

echo [2/2] Building Android 17+ Only APK (minSdk=37, targetSdk=37)...
call gradle assembleDebug -PappMinSdk=37 --no-daemon
if %errorlevel% neq 0 (
    echo [ERROR] Android 17+ build failed!
    pause
    exit /b 1
)
copy /Y "app\build\outputs\apk\debug\app-debug.apk" "dist-apks\Transformers-DOTM-HD-Android17-Only.apk" >nul

echo.
echo [SUCCESS] Both APKs are ready inside the dist-apks folder!
pause
