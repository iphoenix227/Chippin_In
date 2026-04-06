REM Hex-ish noise lines (plain echo; optional COLOR via CL_INK_MODE=rotate; ReadPace between rows).
setlocal EnableDelayedExpansion
for /l %%R in (1,1,6) do (
  if defined ROOT call "%ROOT%modules\core.bat" MaybeRandomInk
  set "_line="
  for /l %%C in (1,1,40) do (
    set /a "_x=!random! %% 16"
    if !_x!==0 set "_line=!_line!0"
    if !_x!==1 set "_line=!_line!1"
    if !_x!==2 set "_line=!_line!2"
    if !_x!==3 set "_line=!_line!3"
    if !_x!==4 set "_line=!_line!4"
    if !_x!==5 set "_line=!_line!5"
    if !_x!==6 set "_line=!_line!6"
    if !_x!==7 set "_line=!_line!7"
    if !_x!==8 set "_line=!_line!8"
    if !_x!==9 set "_line=!_line!9"
    if !_x!==10 set "_line=!_line!A"
    if !_x!==11 set "_line=!_line!B"
    if !_x!==12 set "_line=!_line!C"
    if !_x!==13 set "_line=!_line!D"
    if !_x!==14 set "_line=!_line!E"
    if !_x!==15 set "_line=!_line!F"
  )
  echo MEM %%R: !_line!
  if defined ROOT call "%ROOT%modules\core.bat" RestoreInk
  if defined ROOT call "%ROOT%modules\core.bat" ReadPace
)
endlocal
exit /b 0
