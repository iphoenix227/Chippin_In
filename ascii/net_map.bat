REM Topology sketch — dots instead of vertical bars.
echo   NODE-A .... RELAY .... NODE-B
call "%ROOT%modules\core.bat" ReadPace
echo   ....                   ....
call "%ROOT%modules\core.bat" ReadPace
echo   CACHE               MIRROR
call "%ROOT%modules\core.bat" ReadPace
echo   .....................
call "%ROOT%modules\core.bat" ReadPace
echo              GATE
exit /b 0
