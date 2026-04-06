REM Module: upload - block fill + dash empty; CL_CHCP_UTF8=1 for Unicode block bar.
setlocal EnableDelayedExpansion
set /a "_w=18"
echo UPLOAD STREAM // SECTOR 9
call "%ROOT%modules\core.bat" ReadPace
for /l %%i in (1,1,!_w!) do (
  set "_bar=["
  for /l %%j in (1,1,!_w!) do (
    if %%j leq %%i (
      set "_bar=!_bar!█"
    ) else (
      set "_bar=!_bar!-"
    )
  )
  set "_bar=!_bar!]"
  set /a "_pct=%%i * 100 / !_w!"
  echo !_bar!  %%i/!_w!  ^(!_pct!%%^)
  call "%ROOT%modules\core.bat" ReadPace
)
echo DONE.
endlocal
exit /b 0
