@echo off
REM Library routines for CyberLoader. Always invoked with: call "%ROOT%modules\core.bat" <label> [args]
if /i "%~1"=="InitEnv" goto InitEnv
if /i "%~1"=="Delay" goto Delay
if /i "%~1"=="PhasePause" goto PhasePause
if /i "%~1"=="PickRandomModule" goto PickRandomModule
if /i "%~1"=="ResolveRandomModule" goto ResolveRandomModule
if /i "%~1"=="RunResolvedModule" goto RunResolvedModule
if /i "%~1"=="LogLine" goto LogLine
if /i "%~1"=="StoryBeat" goto StoryBeat
if /i "%~1"=="RandomInk" goto RandomInk
if /i "%~1"=="RestoreInk" goto RestoreInk
if /i "%~1"=="MaybeRandomInk" goto MaybeRandomInk
if /i "%~1"=="ReadPace" goto ReadPace
if /i "%~1"=="Cleanup" goto Cleanup
exit /b 2

:InitEnv
if "%CL_CHCP_UTF8%"=="1" chcp 65001 >nul 2>&1
title %CL_TITLE%
color %CL_COLOR%
exit /b 0

:MaybeRandomInk
if /i not "!CL_INK_MODE!"=="rotate" exit /b 0

:RandomInk
REM Native COLOR only (no ANSI). Dark backgrounds, bright foregrounds.
set /a "_ri=!random! %% 10"
if !_ri!==0 color 0a
if !_ri!==1 color 0b
if !_ri!==2 color 0c
if !_ri!==3 color 0d
if !_ri!==4 color 0e
if !_ri!==5 color 02
if !_ri!==6 color 03
if !_ri!==7 color 05
if !_ri!==8 color 06
if !_ri!==9 color 08
set "_ri="
exit /b 0

:RestoreInk
if /i "!CL_INK_MODE!"=="rotate" color %CL_COLOR%
exit /b 0

:ReadPace
REM Random pause between echoed lines (whole seconds). Uses ping (portable; no TIMEOUT/errorlevel quirks).
if "%CL_TURBO%"=="1" exit /b 0
set /a "_rpl=!CL_READ_PACE_MIN_SEC!" 2>nul
set /a "_rph=!CL_READ_PACE_MAX_SEC!" 2>nul
if not defined _rpl set /a "_rpl=1"
if not defined _rph set /a "_rph=2"
if !_rpl! lss 1 set /a "_rpl=1"
if !_rph! lss !_rpl! set /a "_rph=!_rpl!"
set /a "_span=!_rph!-!_rpl!+1"
set /a "_wait=!random! %% !_span! + !_rpl!"
set /a "_pn=!_wait!+1"
if !_pn! lss 2 set /a "_pn=2"
ping 127.0.0.1 -n !_pn! >nul 2>&1
set "_rpl=" & set "_rph=" & set "_span=" & set "_wait=" & set "_pn="
exit /b 0

:Delay
if "%CL_TURBO%"=="1" exit /b 0
if "%~2"=="0" exit /b 0
set /a "_cld=%~2+1" 2>nul
if not defined _cld set /a "_cld=2"
ping 127.0.0.1 -n !_cld! >nul 2>&1
set "_cld="
exit /b 0

:PhasePause
if "%CL_TURBO%"=="1" exit /b 0
if "%CL_PHASE_PAUSE_SEC%"=="0" exit /b 0
set /a "_clp=%CL_PHASE_PAUSE_SEC%+1" 2>nul
if !_clp! leq 1 set /a "_clp=2"
ping 127.0.0.1 -n !_clp! >nul 2>&1
set "_clp="
exit /b 0

:PickRandomModule
set "_cnt=0"
for %%F in ("%ROOT%%~2\*.bat") do set /a _cnt+=1
if !_cnt!==0 exit /b 0
set /a "_pick=!random! %% !_cnt! + 1"
set "_i=0"
set "_target="
for %%F in ("%ROOT%%~2\*.bat") do (
  set /a _i+=1
  if !_i!==!_pick! set "_target=%%~fF"
)
if defined _target call "!_target!"
set "_cnt=" & set "_pick=" & set "_i=" & set "_target="
exit /b 0

:ResolveRandomModule
set "CL_SEL_PATH=" & set "CL_SEL_NAME="
set "_cnt=0"
for %%F in ("%ROOT%%~2\*.bat") do set /a _cnt+=1
if !_cnt!==0 exit /b 1
set /a "_pick=!random! %% !_cnt! + 1"
set "_i=0"
for %%F in ("%ROOT%%~2\*.bat") do (
  set /a _i+=1
  if !_i!==!_pick! (
    set "CL_SEL_PATH=%%~fF"
    set "CL_SEL_NAME=%%~nxF"
  )
)
set "_cnt=" & set "_pick=" & set "_i="
exit /b 0

:RunResolvedModule
if defined CL_SEL_PATH call "!CL_SEL_PATH!"
exit /b 0

:LogLine
setlocal EnableDelayedExpansion
set "_msg=%~2"
set "_pad=0"
if defined CL_LOG_JITTER_MAX (
  set /a "_lm=!CL_LOG_JITTER_MAX!" 2>nul
  if !_lm! gtr 72 set "_lm=72"
  if !_lm! gtr 0 set /a "_pad=!random! %% (!_lm!+1)"
)
set "_spc="
if !_pad! gtr 0 for /l %%S in (1,1,!_pad!) do set "_spc=!_spc! "
echo !_spc![!TIME:~0,8!] !_msg!
endlocal & exit /b 0

:StoryBeat
REM Sequential gig arc: text\story\*.bat sorted by name; state in CL_STORY_FILE (default %TEMP%\CyberLoader_story.idx).
setlocal EnableDelayedExpansion
if not defined CL_STORY_FILE set "CL_STORY_FILE=%TEMP%\CyberLoader_story.idx"
set "_sf=!CL_STORY_FILE!"
set /a "_bc=0"
for %%F in ("%ROOT%text\story\*.bat") do set /a _bc+=1
if !_bc!==0 ( endlocal & exit /b 0 )
set /a "_idx=0"
if exist "!_sf!" (<"!_sf!" set /p "_idx=")
if "!_idx!"=="" set /a "_idx=0"
set /a "_idx+=1"
if !_idx! gtr !_bc! set /a "_idx=1"
set /a "_n=0"
set "_target="
for /f "delims=" %%G in ('dir /b /on "!ROOT!text\story\*.bat" 2^>nul') do (
  set /a _n+=1
  if !_n!==!_idx! set "_target=!ROOT!text\story\%%G"
)
if not defined _target ( endlocal & exit /b 0 )
call "!_target!"
> "!_sf!" echo !_idx!
endlocal & exit /b 0

:Cleanup
color
title Command Prompt
exit /b 0
