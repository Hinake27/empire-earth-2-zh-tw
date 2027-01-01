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
if not exist "%GAME%zh_tw_pack.txt" (
  echo [STOP] The Chinese pack is not installed here. Nothing was changed.
  goto end
)
for /f "usebackq delims=" %%F in ("%SRC%files.txt") do if exist "%GAME%%%F" del /F /Q "%GAME%%%F"
rem rd without /S only removes EMPTY folders
for %%D in (db\Text db\UI db EE2X_db\Text EE2X_db\UI EE2X_db) do if exist "%GAME%%%D\" rd "%GAME%%%D" 2>nul
set "LEFT="
for /f "usebackq delims=" %%F in ("%SRC%files.txt") do if exist "%GAME%%%F" set "LEFT=1"
if defined LEFT (
  echo [ERROR] Some files could not be removed. Close the game and run again.
  goto end
)
del /F /Q "%GAME%zh_tw_pack.txt"
echo [OK] Chinese pack removed. The game is back to English.
goto end

:end
echo.
if not defined NOPAUSE pause
endlocal
