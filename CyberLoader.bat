@echo off
cd /d "%~dp0"
set "ROOT=%~dp0"
set "WORK=%~dp0"
if "%WORK:~-1%"=="\" set "WORK=%WORK:~0,-1%"

if not exist "%ROOT%config\settings.bat" (
  if exist "%ROOT%config\settings.example.bat" (
    copy /y "%ROOT%config\settings.example.bat" "%ROOT%config\settings.bat" >nul
  ) else (
    echo ERROR: Missing config\settings.example.bat
    pause
    exit /b 1
  )
)
call "%ROOT%config\settings.bat"
if not defined CL_MAXIMIZE_MAIN set "CL_MAXIMIZE_MAIN=1"

REM Second stage runs inside a /MAX console. First stage re-execs and exits.
if /i "%~1"=="_MX" goto _EntryMain
if /i not "%CL_MAXIMIZE_MAIN%"=="0" (
  start "CyberLoader" /MAX /D "%WORK%" cmd /c call "%~f0" _MX
  exit /b 0
)

:_EntryMain
setlocal EnableDelayedExpansion
if not defined CL_UI_MODE set "CL_UI_MODE=log"
if not defined CL_LOG_PAUSE_SEC set "CL_LOG_PAUSE_SEC=4"
if not defined CL_INK_MODE set "CL_INK_MODE=rotate"
if not defined CL_INLINE_TEXT_BIAS set "CL_INLINE_TEXT_BIAS=7"
if not defined CL_READ_PACE_MIN_SEC set "CL_READ_PACE_MIN_SEC=2"
if not defined CL_READ_PACE_MAX_SEC set "CL_READ_PACE_MAX_SEC=4"
if not defined CL_CHCP_UTF8 set "CL_CHCP_UTF8=1"
if not defined CL_LOG_JITTER_MAX set "CL_LOG_JITTER_MAX=28"
if not defined CL_STORY_ENABLED set "CL_STORY_ENABLED=1"
if not defined CL_STORY_CHANCE set "CL_STORY_CHANCE=22"
call "%ROOT%modules\core.bat" InitEnv
if errorlevel 1 (
  echo ERROR: InitEnv failed.
  pause
  exit /b 1
)

if "%CL_STARTUP_DELAY_SEC%" gtr "0" call "%ROOT%modules\core.bat" Delay %CL_STARTUP_DELAY_SEC%

if /i not "!CL_UI_MODE!"=="classic" goto LogUIMode

REM ----- Classic UI (fullscreen cycle, clears each loop) -----
:ClassicMainLoop
cls
echo %CL_HEADER%
if "%CL_SHOW_EXIT_HINT%"=="1" (
  echo.
  echo Close this window or press Ctrl+C to stop.
  echo.
)
if /i "!CL_RUN_MODE!"=="single" goto ClassicSinglePick
call "%ROOT%modules\core.bat" MaybeRandomInk
call "%ROOT%modules\core.bat" PickRandomModule text
call "%ROOT%modules\core.bat" RestoreInk
call "%ROOT%modules\core.bat" PhasePause
call "%ROOT%modules\core.bat" MaybeRandomInk
call "%ROOT%modules\core.bat" PickRandomModule ascii
call "%ROOT%modules\core.bat" RestoreInk
call "%ROOT%modules\core.bat" PhasePause
call "%ROOT%modules\core.bat" MaybeRandomInk
call "%ROOT%modules\core.bat" PickRandomModule loaders
call "%ROOT%modules\core.bat" RestoreInk
call "%ROOT%modules\core.bat" PhasePause
call "%ROOT%modules\core.bat" MaybeRandomInk
call "%ROOT%modules\core.bat" PickRandomModule effects
call "%ROOT%modules\core.bat" RestoreInk
goto ClassicAfterPick
:ClassicSinglePick
set /a "_sp=!random! %% 4"
if !_sp!==0 (
  call "%ROOT%modules\core.bat" MaybeRandomInk
  call "%ROOT%modules\core.bat" PickRandomModule text
  call "%ROOT%modules\core.bat" RestoreInk
)
if !_sp!==1 (
  call "%ROOT%modules\core.bat" MaybeRandomInk
  call "%ROOT%modules\core.bat" PickRandomModule ascii
  call "%ROOT%modules\core.bat" RestoreInk
)
if !_sp!==2 (
  call "%ROOT%modules\core.bat" MaybeRandomInk
  call "%ROOT%modules\core.bat" PickRandomModule loaders
  call "%ROOT%modules\core.bat" RestoreInk
)
if !_sp!==3 (
  call "%ROOT%modules\core.bat" MaybeRandomInk
  call "%ROOT%modules\core.bat" PickRandomModule effects
  call "%ROOT%modules\core.bat" RestoreInk
)
set "_sp="
:ClassicAfterPick
call "%ROOT%modules\core.bat" Delay %CL_CYCLE_SLEEP_SEC%
goto ClassicMainLoop

REM ----- Log UI (default): rolling activity log + optional story beats -----
:LogUIMode
cls
echo %CL_HEADER%
call "%ROOT%modules\core.bat" LogLine "LOG   session_root=!ROOT!"
if "%CL_SHOW_EXIT_HINT%"=="1" (
  call "%ROOT%modules\core.bat" LogLine "NOTE  Close this window or press Ctrl+C to stop."
)
echo.

:LogMainLoop
set /a "_attempt=0"
:LogInlinePick
set /a "_attempt+=1"
if !_attempt! gtr 12 goto LogAfterWork
set /a "_c=!random! %% 10"
set "_cat=text"
if !_c! geq !CL_INLINE_TEXT_BIAS! (
  set /a "_sub=!random! %% 3"
  if !_sub!==0 set "_cat=ascii"
  if !_sub!==1 set "_cat=loaders"
  if !_sub!==2 set "_cat=effects"
)
call "%ROOT%modules\core.bat" ResolveRandomModule "!_cat!"
if not defined CL_SEL_PATH goto LogInlinePick
call "%ROOT%modules\core.bat" LogLine "RUN   inline !_cat! !CL_SEL_NAME!"
call "%ROOT%modules\core.bat" MaybeRandomInk
call "%ROOT%modules\core.bat" RunResolvedModule
call "%ROOT%modules\core.bat" RestoreInk
call "%ROOT%modules\core.bat" LogLine "OK    inline !_cat! !CL_SEL_NAME! (local)"
set "_cat=" & set "_attempt=" & set "_c=" & set "_sub="

:LogAfterWork
set /a "_sr=!random! %% 100"
if /i "!CL_STORY_ENABLED!"=="1" if !_sr! lss !CL_STORY_CHANCE! call "%ROOT%modules\core.bat" StoryBeat
call "%ROOT%modules\core.bat" Delay %CL_LOG_PAUSE_SEC%
goto LogMainLoop

REM Normal exit path (batch screensavers typically stop via Ctrl+C; Cleanup is here for future use.)
:End
call "%ROOT%modules\core.bat" Cleanup
endlocal
exit /b 0
