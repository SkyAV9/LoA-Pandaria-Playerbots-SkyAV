@echo off
setlocal
set "MYSQLBIN=C:\Program Files\MySQL\MySQL Server 8.0\bin"
set "SQL=%~dp0custom-fixes_revert.sql"
echo Undoing custom fixes D4, D6, D7, D9, D16-D22 (restoring the original rows)...
echo (The database must be running; stop the world server first.)
echo.
"%MYSQLBIN%\mysql.exe" --login-path=mopbackup -t world < "%SQL%"
if errorlevel 1 (
    echo.
    echo *** FAILED *** Send Claude a screenshot of this window.
) else (
    echo.
    echo DONE. Run Check Custom Fixes.bat: every line should say NOT APPLIED.
)
pause
