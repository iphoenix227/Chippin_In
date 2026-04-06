REM Edgerunner / merc one-liners (original).
setlocal EnableDelayedExpansion
echo [!TIME:~0,8!] SOLO: "Plan A was stealth. We're on Plan bullet."
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] TECHIE: "It's not magic, it's bandwidth and spite."
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] NETRUN: "Your firewall has feelings. I hurt them."
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] MEDTECH: "You're 40%% chrome and 120%% bad decisions."
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] FIXER: "Introductions cost extra. Silence costs more."
endlocal
exit /b 0
