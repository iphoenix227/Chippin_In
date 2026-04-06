REM Fake sector integrity + mini bracket bar per row.
setlocal EnableDelayedExpansion
set /a "_bw=18"
echo SECTOR INTEGRITY SCAN
call "%ROOT%modules\core.bat" ReadPace
for /l %%S in (1,1,8) do (
  set /a "_ok=!random! %% 20"
  set /a "_fill=(!random! %% !_bw!) + 1"
  set "_bar=["
  for /l %%j in (1,1,!_bw!) do (
    if %%j leq !_fill! (set "_bar=!_bar!█") else (set "_bar=!_bar!-")
  )
  set "_bar=!_bar!]"
  if !_ok! gtr 2 (
    echo   !_bar!  sector_%%S  OK
  ) else (
    echo   !_bar!  sector_%%S  REPAIR QUEUED
  )
  call "%ROOT%modules\core.bat" ReadPace
)
echo SCAN COMPLETE
endlocal
exit /b 0
