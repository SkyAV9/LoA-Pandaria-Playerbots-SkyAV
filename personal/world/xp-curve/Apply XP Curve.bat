@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0xp-curve_apply.sql"
echo Applying the custom XP curve (levels 58-89)...
echo (The database must be running; stop the world server first. The change takes effect when it starts.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup -t world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** FAILED *** Send Claude a screenshot of this window.
) else (
    echo.
    echo DONE. Read the RESULT line above, then start the servers.
)
pause
