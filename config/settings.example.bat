REM CyberLoader user settings
REM Copy this file to settings.bat (same folder). settings.bat is gitignored.

REM log     = rolling activity log (default).
REM classic = fullscreen clear/scroll cycle.
set "CL_UI_MODE=log"

REM Pause after each log tick (inline module + optional story beat).
set "CL_LOG_PAUSE_SEC=4"

REM Log mode: random leading spaces on log lines (0 = off, 1-72 = max indent).
set "CL_LOG_JITTER_MAX=28"

REM Gig storyline: sequential beats in text\story\*.bat (sorted by filename).
REM 1 = enabled. CL_STORY_CHANCE = 0-99, odds after each tick to advance one beat.
set "CL_STORY_ENABLED=1"
set "CL_STORY_CHANCE=22"
REM Optional: full path to story index file (default %TEMP%\CyberLoader_story.idx).
REM set "CL_STORY_FILE=%TEMP%\CyberLoader_story.idx"

REM Visuals without ANSI: rotate console ink via native COLOR during modules.
set "CL_INK_MODE=rotate"

REM Log mode: pick text 0..9; if roll ^>= this value, use ascii/loaders/effects. Default 7 = 70%% text.
set "CL_INLINE_TEXT_BIAS=7"

REM Random delay between echoed lines inside modules (whole seconds; ping-based).
set "CL_READ_PACE_MIN_SEC=2"
set "CL_READ_PACE_MAX_SEC=4"

REM 1 = relaunch once in a START /MAX console. 0 = normal window size.
set "CL_MAXIMIZE_MAIN=1"

REM Window title and console colors (see COLOR /? )
set "CL_TITLE=CyberLoader"
set "CL_COLOR=0a"

REM 1 = chcp 65001 (UTF-8). Recommended: loaders use Unicode block (█) for progress bars.
REM 0 = OEM code page; block bars may show wrong glyphs - use only if you must.
set "CL_CHCP_UTF8=1"

REM Seconds before the first cycle (approximate; uses ping delay).
set "CL_STARTUP_DELAY_SEC=0"

REM Pause between full cycles (classic UI).
set "CL_CYCLE_SLEEP_SEC=3"

REM Pause between phases inside one cycle (classic UI).
set "CL_PHASE_PAUSE_SEC=1"

REM fullcycle = one random module from each folder per loop.
REM single    = one random folder per loop.
set "CL_RUN_MODE=fullcycle"

set "CL_HEADER=NETRUN // UPLINK STANDBY"

set "CL_SHOW_EXIT_HINT=1"

REM 1 = skip delay helpers (testing only).
set "CL_TURBO=0"
