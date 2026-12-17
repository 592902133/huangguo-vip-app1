@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo ==========================================
echo       黄果短剧 APK 一键编译工具
echo ==========================================
echo.
where flutter >nul 2>nul
if errorlevel 1 (
  echo [错误] 未找到 Flutter。请先安装 Flutter SDK，并将 flutter\bin 添加到 PATH。
  echo 安装完成后重新打开本窗口，再运行本脚本。
  pause
  exit /b 1
)
where java >nul 2>nul
if errorlevel 1 (
  echo [错误] 未找到 Java。请安装 JDK 17 并配置 JAVA_HOME 和 PATH。
  pause
  exit /b 1
)
echo [1/3] 检查 Flutter 和 Android 环境...
flutter doctor
if errorlevel 1 (
  echo.
  echo Flutter 环境检查发现问题，请先按上方提示修复。
  pause
  exit /b 1
)
echo.
echo [2/3] 获取项目依赖...
flutter pub get
if errorlevel 1 goto failed
echo.
echo [3/3] 正在编译 Android Release APK...
flutter build apk --release
if errorlevel 1 goto failed
echo.
echo ==========================================
echo 编译成功！APK 文件位置：
echo %CD%\build\app\outputs\flutter-apk\app-release.apk
echo ==========================================
if exist "build\app\outputs\flutter-apk\app-release.apk" start "" explorer /select,"%CD%\build\app\outputs\flutter-apk\app-release.apk"
pause
exit /b 0
:failed
echo.
echo [编译失败] 请查看上方错误信息；常见原因是网络依赖下载失败或 Android SDK 未配置。
pause
exit /b 1
