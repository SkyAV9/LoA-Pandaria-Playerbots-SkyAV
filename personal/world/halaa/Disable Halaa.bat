@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0disable-halaa.sql"

echo Disabling Halaa (Nagrand) outdoor PvP. Keep this window open until it says DONE.
echo (The database must be running; the world server and authserver must be stopped.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** UPDATE FAILED *** Do not start the world server. Send Claude a screenshot of this window.
) else (
    echo DONE. You can start the servers.
)
pause
