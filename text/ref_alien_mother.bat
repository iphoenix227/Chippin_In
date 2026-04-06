REM Homage: cold shipboard AI tone (original; not verbatim).
setlocal EnableDelayedExpansion
echo [!TIME:~0,8!] MU-TH-UR 6000: priority override  -  science officer eyes only.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] LIFESIGN: motion on deck C  -  recommend flamethrower before questions.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] OVERRIDE: commercial towing vehicle  -  assets exceed insurance clause.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] BREATHABLE: atmosphere "within spec"  -  optimism not guaranteed.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] CREW EXPENDABLE  -  footer text redacted by legal (simulated).
endlocal
exit /b 0
