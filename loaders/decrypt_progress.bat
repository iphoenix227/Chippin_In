REM Module: decrypt - block fill + ASCII dashes; set CL_CHCP_UTF8=1 so full block (█) renders (see settings.example.bat).
setlocal EnableDelayedExpansion
set /a "_steps=12"
set /a "_bw=28"
echo DECRYPT // LAYER 3
call "%ROOT%modules\core.bat" ReadPace
for /l %%i in (1,1,!_steps!) do (
  set /a "_nf=%%i * !_bw! / !_steps!"
  if !_nf! lss 1 set /a "_nf=1"
  set "_bar=["
  for /l %%j in (1,1,!_bw!) do (
    if %%j leq !_nf! (
      set "_bar=!_bar!█"
    ) else (
      set "_bar=!_bar!-"
    )
  )
  set "_bar=!_bar!]"
  set /a "_pct=%%i * 100 / !_steps!"
  echo !_bar!  stage %%i/!_steps!  ^(!_pct!%%^)
  call "%ROOT%modules\core.bat" ReadPace
)
echo KEY_OK
endlocal
exit /b 0
