@rem zip([-r] [-q] [-0..9] [-x pattern...] archive file...): N in env:ERRORLEVEL
@rem   addFilesToAZipArchiveThroughTheTarOfWindows(archive, files)
:zip
@set ".zp.q="&@set ".zp.arc="&@set ".zp.files="&@set ".zp.x="&@set ".zp.rc=0"&@set ".zp.level="
  :zip.opt
  @if "%~1" == "" (@goto zip.run)
@set ".zp.w=%~1"
  @if "%.zp.w%" == "-h" (@goto zip.help)
  @if "%.zp.w%" == "--help" (@goto zip.help)
  @if "%.zp.w%" == "-v" @if NOT defined .zp.arc (@echo zip ^(banix^) 0.1, through bsdtar of Windows&@goto zip.end)
  @if "%.zp.w%" == "--version" (@echo zip ^(banix^) 0.1, through bsdtar of Windows&@goto zip.end)
  @if "%.zp.w%" == "-x" (@shift /1&@goto zip.excl)
  @if defined .zp.x @if NOT "%.zp.w:~0,1%" == "-" (@set ".zp.x=%.zp.x% --exclude "%~1""&@shift /1&@goto zip.opt)
@set ".zp.k="
@for %%O in (-r -R --recurse-paths -D -X -y -o -T -l -ll) do @if "%.zp.w%" == "%%O" @set ".zp.k=1"
@for %%O in (-0 -1 -2 -3 -4 -5 -6 -7 -8 -9) do @if "%.zp.w%" == "%%O" @set ".zp.level=%%O"&@set ".zp.k=1"
  @if "%.zp.w%" == "-q" (@set ".zp.q=1"&@set ".zp.k=1")
  @if "%.zp.w%" == "--quiet" (@set ".zp.q=1"&@set ".zp.k=1")
  @if defined .zp.k (@shift /1&@goto zip.opt)
  @if "%.zp.w:~0,1%" == "-" @if NOT "%.zp.w%" == "-" (@echo(zip error: Invalid command arguments ^(%.zp.w% is not supported^)>&2&@set ".zp.rc=16"&@goto zip.end)
  @if NOT defined .zp.arc (@set ".zp.arc=%~1"&@shift /1&@goto zip.opt)
@set ".zp.files=%.zp.files% "%~1""
@shift /1
@goto zip.opt
  :zip.excl
@set ".zp.x=%.zp.x% "
@goto zip.opt
  :zip.help
@echo Usage: %~n0 [-r] [-q] [-0..9] [-x pattern...] archive file...
@echo Add files to a zip archive, or make it; folders go in whole.
@echo(
@echo   -r      recurse into folders ^(always^)
@echo   -q      quiet
@echo   -0      store only; -1..-9 compress ^(deflate^)
@echo   -x PAT  leave out files that match PAT, up to the next option
@echo(
@echo An archive without .zip gets it. The work is done by the tar of Windows ^(bsdtar^).
@goto zip.end
  :zip.run
  @if NOT defined .zp.arc (@echo(zip error: Nothing to do!>&2&@set ".zp.rc=12"&@goto zip.end)
  @if NOT defined .zp.files (@echo(zip error: Nothing to do! ^(%.zp.arc%^)>&2&@set ".zp.rc=12"&@goto zip.end)
@for %%A in ("%.zp.arc%") do @if "%%~xA" == "" @set ".zp.arc=%.zp.arc%.zip"
@set ".zp.opt="
  @if "%.zp.level%" == "-0" (@set ".zp.opt=--options zip:compression=store")
@set ".zp.tmp=%.zp.arc%.%RANDOM%.tmp"
@set ".zp.old="
  @if exist "%.zp.arc%" (@set ".zp.old=@"%.zp.arc%"")
@set ".zp.log=%TEMP%\zip.%RANDOM%%RANDOM%.txt"
@"%SystemRoot%\System32\tar.exe" --format zip %.zp.opt% -c -v -f "%.zp.tmp%" %.zp.x% %.zp.old% %.zp.files% 2>"%.zp.log%"
@set ".zp.rc=%ERRORLEVEL%"
  @if NOT "%.zp.rc%" == "0" (@type "%.zp.log%" >&2&@del "%.zp.tmp%" >NUL 2>NUL&@set ".zp.rc=18"&@goto zip.clean)
@move /y "%.zp.tmp%" "%.zp.arc%" >NUL
  @if defined .zp.q (@goto zip.clean)
@for /f "usebackq tokens=1*" %%A in ("%.zp.log%") do @if "%%A" == "a" @echo(  adding: %%B
  :zip.clean
@del "%.zp.log%" >NUL 2>NUL
  :zip.end
@set "ERRORLEVEL=%.zp.rc%"
@for /f "delims==" %%V in ('@set .zp. 2^>NUL') do @set "%%V="
@goto .std.err.out

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
