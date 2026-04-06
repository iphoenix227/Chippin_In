REM Module: ICE / protocol flavored lines (ASCII).
setlocal EnableDelayedExpansion
echo [!TIME:~0,8!] ICE probe: deferred (whitelist match).
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] Packet entropy within expected band.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] Deep scan: no anomalies on edge VLAN.
endlocal
exit /b 0
