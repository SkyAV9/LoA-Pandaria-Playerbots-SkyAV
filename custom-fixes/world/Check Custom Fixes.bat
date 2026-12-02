@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0custom-fixes_check.sql"
echo Checking custom fixes D4, D6, D7, D9, D16-D27...
echo (The database must be running. This only reads; it changes nothing.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup -t world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** FAILED *** Send Claude a screenshot of this window.
) else (
    echo.
    echo DONE. Every line above should say APPLIED.
)
pause
