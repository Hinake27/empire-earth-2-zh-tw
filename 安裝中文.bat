@echo off
setlocal DisableDelayedExpansion
title Empire Earth II - Traditional Chinese
set "SRC=%~dp0"
set "GAME="
if exist "%SRC%EE2.exe" set "GAME=%SRC%"
if not defined GAME if exist "%SRC%..\EE2.exe" for %%I in ("%SRC%..") do set "GAME=%%~fI\"
if not "%~1"=="" if exist "%~1\EE2.exe" for %%I in ("%~1") do set "GAME=%%~fI\"
if not defined GAME (
  echo [ERROR] EE2.exe not found.
  echo Put this folder inside the game folder, next to EE2.exe, and run again.
  goto end
)
if not exist "%SRC%files.txt" (
  echo [ERROR] files.txt is missing. Extract the whole zip first.
  goto end
)
echo Game folder: "%GAME%"
if exist "%GAME%zh_tw_pack.txt" goto copy
if exist "%GAME%db\" goto busy
if exist "%GAME%EE2X_db\" goto busy
:copy
xcopy "%SRC%db" "%GAME%db\" /E /I /Y /Q >nul || goto fail
xcopy "%SRC%EE2X_db" "%GAME%EE2X_db\" /E /I /Y /Q >nul || goto fail
copy /Y "%SRC%files.txt" "%GAME%zh_tw_pack.txt" >nul || goto fail
for /f "usebackq delims=" %%F in ("%SRC%files.txt") do if not exist "%GAME%%%F" goto fail
echo [OK] Traditional Chinese installed. Start the game normally.
goto end
:busy
echo [STOP] A "db" or "EE2X_db" folder from another mod already exists.
echo Nothing was changed. Move it away first, then run again.
goto end
:fail
echo [ERROR] Copy failed. Close the game, or run as administrator, then try again.
goto end

:end
echo.
if not defined NOPAUSE pause
endlocal
