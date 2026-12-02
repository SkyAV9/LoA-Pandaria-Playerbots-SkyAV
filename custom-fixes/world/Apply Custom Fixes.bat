@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0custom-fixes_apply.sql"
echo Applying custom fixes D4, D6, D7, D9, D16-D27 to the world database...
echo (The database must be running; stop the world server first. The changes take effect when it starts.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup -t world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** FAILED *** Send Claude a screenshot of this window.
) else (
    echo.
    echo DONE. Now run Check Custom Fixes.bat, then start the servers.
)
pause
