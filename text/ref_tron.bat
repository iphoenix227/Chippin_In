REM Homage: grid, users, programs (original).
setlocal EnableDelayedExpansion
echo [!TIME:~0,8!] MCP BROADCAST: all routines must observe light-cycle right-of-way.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] RECOGNIZER: user stray on grid 7  -  escort or derezz, your call.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] DISK WAR: jai alai physics enabled  -  helmets mandatory.
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] FLYNN'S: arcade basement humidity 99%%  -  nostalgia or leak?
call "%ROOT%modules\core.bat" ReadPace
echo [!TIME:~0,8!] END OF LINE. (queue next process.)
endlocal
exit /b 0
