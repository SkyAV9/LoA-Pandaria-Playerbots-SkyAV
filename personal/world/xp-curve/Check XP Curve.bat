@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0xp-curve_check.sql"
echo Checking the XP curve (levels 58-89)...
echo (The database must be running. This only reads; it changes nothing.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup -t world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** FAILED *** Send Claude a screenshot of this window.
) else (
    echo.
    echo DONE. Read the RESULT line above.
)
pause
