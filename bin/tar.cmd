@rem tar(options... files...): N in env:ERRORLEVEL
@rem   runTheTarOfWindows(arguments)
:tar
  @if NOT exist "%SystemRoot%\System32\tar.exe" (@echo(%~n0: this Windows has no tar.exe ^(it came with Windows 10 1803^)>&2&@set "ERRORLEVEL=1"&@goto .std.err.out)
@rem The tar of Windows is bsdtar; it reads the options of GNU tar that people type: -czf, -xzf, -tvf, -C, --exclude, -j, -J.
@"%SystemRoot%\System32\tar.exe" %*
@set "ERRORLEVEL=%ERRORLEVEL%"
@goto .std.err.out

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
