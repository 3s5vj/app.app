@echo off
chcp 65001 >nul
echo ==========================================
echo   رفع تطبيق اشور الى GitHub بالكامل
echo   (يشمل مجلد .github لبناء ملف APK)
echo ==========================================
echo.
set /p REPO_URL="الصق رابط مستودع GitHub هنا (مثال: https://github.com/user/ashur.git): "
if "%REPO_URL%"=="" (
    echo لم تقم بادخال الرابط!
    pause
    exit /b
)
cd /d "%~dp0"
if not exist ".git" (
    git init
    git branch -M main
)
git add -A
git commit -m "Upload Ashur app with APK workflow"
git remote remove origin 2>nul
git remote add origin "%REPO_URL%"
git push -u origin main --force
echo.
echo تم الرفع بنجاح! اذهب الى تبويب Actions في GitHub لتحميل ملف APK.
pause
