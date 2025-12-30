@echo off
setlocal EnableDelayedExpansion

:: Use current user's LocalAppData path
set "file=%LOCALAPPDATA%\Roblox\LocalStorage\RobloxCookies.dat"

if not exist "%file%" (
    echo Account already unbanned!
    goto end_pause
)

echo (this only works with other accounts not the same one)
echo.
echo Unbanning LocalPlayer...

set /a cycles=%random% %% 3 + 1

for /l %%c in (1,1,%cycles%) do (
    if %%c gtr 1 (
        call :clearLastLine
    )
    call :dots
)

del /f /q "%file%" >nul 2>&1

if exist "%file%" (
    echo Account already unbanned!
) else (
    echo Account unbanned successfully
)

echo.

:end_pause
echo Press any key to continue . . .
pause >nul
exit /b

:dots
<nul set /p=.
powershell -Command "Start-Sleep -Milliseconds 250"
<nul set /p=.
powershell -Command "Start-Sleep -Milliseconds 250"
<nul set /p=.
powershell -Command "Start-Sleep -Milliseconds 250"
echo.
exit /b

:clearLastLine
<nul set /p=[1A[2K
exit /b