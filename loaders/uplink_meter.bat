REM Module: dual-line style meter (ASCII bracket bar + status word).
setlocal EnableDelayedExpansion
set /a "_bw=32"
set /a "_steps=10"
for /l %%i in (1,1,!_steps!) do (
  set /a "_nf=%%i * !_bw! / !_steps!"
  set "_bar=["
  for /l %%j in (1,1,!_bw!) do (
    if %%j leq !_nf! (set "_bar=!_bar!█") else (set "_bar=!_bar!-")
  )
  set "_bar=!_bar!]"
  set /a "_r=!random! %% 5"
  set "_st=STABLE"
  if !_r!==1 set "_st=BUFFERING"
  if !_r!==2 set "_st=THROTTLING"
  if !_r!==3 set "_st=PEAK HOLD"
  if !_r!==4 set "_st=NORMALIZE"
  echo UPLINK !_bar!
  echo          !_st!   ^(slot %%i/!_steps!^)
  call "%ROOT%modules\core.bat" ReadPace
)
echo UPLINK LOCKED.
endlocal
exit /b 0
