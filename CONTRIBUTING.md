# Contributing to CyberLoader

Thanks for helping improve CyberLoader. This project stays **100% Windows batch** (`.bat` only), with **no installers, dependencies, or bundled executables**.

## Before you start

- Read [README.md](README.md) for how the module system works.
- Keep changes **small and focused**.
- Test on a plain Windows machine with default `cmd.exe` if you can.

## Adding a module

1. Create a new `.bat` under `text/`, `text/story/` (ordered storyline beats), `ascii/`, `loaders/`, or `effects/`.
2. Prefer **ASCII punctuation** in `echo` lines (use `-` not Unicode em dash `—`) so default code pages do not show mojibake like `ΓÇö`.
3. Do **not** use `@echo off` at the top of module files. Use `setlocal EnableDelayedExpansion` only if needed; pair with `endlocal` before `exit /b 0`.
4. Avoid infinite loops; `CyberLoader.bat` controls the main loop.
5. Use `ping 127.0.0.1 -n N` for short delays (same pattern as `modules/core.bat`).
6. **No ANSI / VT escape codes** in modules. Use **`COLOR`** via `CL_INK_MODE=rotate` and `MaybeRandomInk` / `RestoreInk` when you want variety.
7. Between output lines, call `call "%ROOT%modules\core.bat" ReadPace` so pacing honors `CL_READ_PACE_*` and `CL_TURBO`.

### Story beats (`text/story/`)

- Filenames sort the order (`001_…bat`, `002_…bat`, …).
- Each beat should call `LogLine` once (or a few times) and exit; keep them lightweight.
- Do not rely on `%1`/`%2` unless you document it.

## Safety and repository hygiene

- No data exfiltration, silent policy changes, or remote payloads.
- Do not commit secrets or `config/settings.bat` (gitignored; ship defaults in `config/settings.example.bat`).

## Pull request checklist

- [ ] PR description explains what changed and why.
- [ ] README updated if you add a new pattern users need to know.
- [ ] **No new runtime dependencies** (no PowerShell requirement, no bundled EXEs).

## Questions

Open an issue for larger design questions before investing heavy time.
