@echo off
REM Aziz-e-Millat School Website - Quick Deploy Script for Windows

echo.
echo 🚀 Aziz-e-Millat School Website - Deployment Script
echo ==================================================
echo.

REM Check if Vercel CLI is installed
where vercel >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Vercel CLI is not installed
    echo.
    echo Install it with:
    echo   npm install -g vercel
    echo.
    pause
    exit /b 1
)

echo ✅ Vercel CLI found
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo 📦 Installing dependencies...
    call npm install
    echo.
)

echo 🎯 Ready to deploy!
echo.
echo Before deploying, make sure you:
echo   1. Have applied the database migration in Supabase
echo   2. Have verified all content is correct
echo   3. Have tested locally with 'npm run dev'
echo.
echo Deployment options:
echo   1. Deploy to preview (vercel^)
echo   2. Deploy to production (vercel --prod^)
echo   3. Cancel
echo.

set /p choice="Choose option (1-3): "

if "%choice%"=="1" goto preview
if "%choice%"=="2" goto production
if "%choice%"=="3" goto cancel
goto invalid

:preview
echo.
echo 🚀 Deploying to preview...
call vercel
goto done

:production
echo.
echo 🚀 Deploying to production...
call vercel --prod
goto done

:cancel
echo.
echo ❌ Deployment cancelled
goto end

:invalid
echo.
echo ❌ Invalid option
goto end

:done
echo.
echo ✅ Deployment complete!
echo.
echo Next steps:
echo   1. Visit your Vercel URL
echo   2. Test all pages and forms
echo   3. Check mobile responsiveness
echo   4. Verify Supabase connection
echo.
echo Need help? Check VERCEL-DEPLOYMENT.md
echo.

:end
pause
