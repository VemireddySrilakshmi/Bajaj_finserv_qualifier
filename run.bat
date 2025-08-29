@echo off
echo ========================================
echo Bajaj Finserv Health Qualifier
echo ========================================
echo.
echo Building the application...
call mvnw.cmd clean package -DskipTests
echo.
if %ERRORLEVEL% NEQ 0 (
    echo Build failed! Please check the error messages above.
    pause
    exit /b 1
)
echo Build successful!
echo.
echo Starting the application...
echo ========================================
java -jar target\qualifier-1.0.0.jar
echo.
echo Application finished.
pause