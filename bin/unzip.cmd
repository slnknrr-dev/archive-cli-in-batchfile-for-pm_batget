@rem unzip([-l] [-o] [-n] [-q] [-d dir] archive [file...] [-x file...]): N in env:ERRORLEVEL
@rem   listOrExtractAZipArchiveThroughTheTarOfWindows(archive, files)
:unzip
@set ".uz.l="&@set ".uz.k="&@set ".uz.q="&@set ".uz.d="&@set ".uz.arc="&@set ".uz.files="&@set ".uz.x="&@set ".uz.inx="&@set ".uz.rc=0"
  :unzip.opt
  @if "%~1" == "" (@goto unzip.run)
@set ".uz.w=%~1"
  @if "%.uz.w%" == "-h" (@goto unzip.help)
  @if "%.uz.w%" == "--help" (@goto unzip.help)
  @if "%.uz.w%" == "-v" @if NOT defined .uz.arc (@echo unzip ^(banix^) 0.1, through bsdtar of Windows&@goto unzip.end)
  @if "%.uz.w%" == "--version" (@echo unzip ^(banix^) 0.1, through bsdtar of Windows&@goto unzip.end)
  @if "%.uz.w%" == "-l" (@set ".uz.l=1"&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-o" (@set ".uz.k="&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-n" (@set ".uz.k=1"&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-q" (@set ".uz.q=1"&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-qq" (@set ".uz.q=1"&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-d" (@set ".uz.d=%~2"&@shift /1&@shift /1&@goto unzip.opt)
  @if "%.uz.w%" == "-x" (@set ".uz.inx=1"&@shift /1&@goto unzip.opt)
  @if "%.uz.w:~0,1%" == "-" (@echo(unzip: option %.uz.w% is not supported>&2&@set ".uz.rc=10"&@goto unzip.end)
  @if NOT defined .uz.arc (@set ".uz.arc=%~1"&@shift /1&@goto unzip.opt)
  @if defined .uz.inx (@set ".uz.x=%.uz.x% --exclude "%~1""&@shift /1&@goto unzip.opt)
@set ".uz.files=%.uz.files% "%~1""
@shift /1
@goto unzip.opt
  :unzip.help
@echo Usage: %~n0 [-l] [-o^|-n] [-q] [-d exdir] archive[.zip] [file...] [-x xfile...]
@echo List or extract the files of a zip archive.
@echo(
@echo   -l         list files ^(short format^)
@echo   -o         overwrite files ^(the default: unzip does not ask^)
@echo   -n         never overwrite existing files
@echo   -q         quiet mode
@echo   -d exdir   extract files into exdir
@echo   -x xfile   leave out these files
@echo(
@echo The work is done by the tar of Windows ^(bsdtar^).
@goto unzip.end
  :unzip.run
  @if NOT defined .uz.arc (@echo Usage: %~n0 [-l] [-o^|-n] [-q] [-d exdir] archive[.zip] [file...]>&2&@set ".uz.rc=10"&@goto unzip.end)
  @if NOT exist "%.uz.arc%" @if exist "%.uz.arc%.zip" (@set ".uz.arc=%.uz.arc%.zip")
  @if NOT exist "%.uz.arc%" (@echo(unzip:  cannot find or open %.uz.arc%, %.uz.arc%.zip or %.uz.arc%.ZIP.>&2&@set ".uz.rc=9"&@goto unzip.end)
  @if defined .uz.l (@goto unzip.list)
  @if NOT defined .uz.q (@echo Archive:  %.uz.arc%)
@set ".uz.c="
  @if defined .uz.d (@if NOT exist "%.uz.d%\" (@md "%.uz.d%" >NUL 2>NUL))
  @if defined .uz.d (@set ".uz.c=-C "%.uz.d%"")
@set ".uz.kk="
  @if defined .uz.k (@set ".uz.kk=-k")
@set ".uz.log=%TEMP%\unzip.%RANDOM%%RANDOM%.txt"
@"%SystemRoot%\System32\tar.exe" -x -v %.uz.kk% -f "%.uz.arc%" %.uz.c% %.uz.x% %.uz.files% 2>"%.uz.log%"
@set ".uz.rc=%ERRORLEVEL%"
  @if NOT defined .uz.q (@for /f "usebackq tokens=1*" %%A in ("%.uz.log%") do @if "%%A" == "x" @call :.uz.say)
@"%SystemRoot%\System32\findstr.exe" /v /b /c:"x " "%.uz.log%" >&2
  @if NOT "%.uz.rc%" == "0" (@set ".uz.rc=1")
@del "%.uz.log%" >NUL 2>NUL
@goto unzip.end
  :unzip.list
@echo Archive:  %.uz.arc%
@echo   Length      Date    Time    Name
@echo ---------  ---------- -----   ----
@set ".uz.n=0"&@set ".uz.sum=0"
@for /f "tokens=5,6,7,8*" %%A in ('@call "%SystemRoot%\System32\tar.exe" -t -v -f "%.uz.arc%" %.uz.files% 2^>NUL') do @call :.uz.row "%%A" "%%B" "%%C" "%%D"
@echo ---------                     -------
@set ".uz.p=         %.uz.sum%"
@set ".uz.s=s"
  @if "%.uz.n%" == "1" (@set ".uz.s=")
@echo %.uz.p:~-9%                     %.uz.n% file%.uz.s%
@goto unzip.end
  :unzip.end
@set "ERRORLEVEL=%.uz.rc%"
@for /f "delims==" %%V in ('@set .uz. 2^>NUL') do @set "%%V="
@goto .std.err.out

@rem uz.say(): void
@rem   printInflatingOrCreating(nameInTheForVariableBOfTheCaller)
:.uz.say
@rem The name stays in the for variable of the caller, so & and other characters in it are never parsed.
@for %%Z in (1) do @set ".uz.t=%%B"
  @if "%.uz.t:~-1%" == "/" (@for %%Z in (1) do @echo(   creating: %%B) else (@for %%Z in (1) do @echo(  inflating: %%B)
@goto :eof

@rem uz.row(size, month, day, timeOrYear): void in env:.uz.n .uz.sum (the name is the for variable E of the caller)
@rem   printOneLineOfTheList(fields)
:.uz.row
@set /a ".uz.n+=1"&@set /a ".uz.sum+=%~1"
@set ".uz.p=         %~1"&@set ".uz.dd=%~3 "
@for %%Z in (1) do @echo(%.uz.p:~-9%  %~2 %.uz.dd:~0,2% %~4   %%E
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
