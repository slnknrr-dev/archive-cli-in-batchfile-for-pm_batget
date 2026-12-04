@echo off
rem tar, zip and unzip in a fresh folder under TEMP.
setlocal
set "W=%TEMP%\archive-test.%RANDOM%%RANDOM%"
md "%W%\d\sub" && cd /d "%W%"
>d\a.txt echo hello
>"d\sub\b & c.txt" echo x
>d\skip.log echo log
echo == zip
call "%BIN%\zip" -r t.zip d -x "*.log"
echo rc %errorlevel%
rem dates depend on the day and the language, so only sizes and names are shown
for /f "tokens=1,5*" %%a in ('call "%BIN%\unzip" -l t.zip ^| findstr /r /c:"^ *[0-9]"') do echo %%a %%b %%c
>e.txt echo extra
call "%BIN%\zip" -q t.zip e.txt
for /f "tokens=1,5*" %%a in ('call "%BIN%\unzip" -l t.zip ^| findstr /r /c:"^ *[0-9]"') do echo %%a %%b %%c
echo == unzip
call "%BIN%\unzip" -d out t.zip
echo rc %errorlevel%
fc /b d\a.txt out\d\a.txt >NUL && echo ok extracted
if exist "out\d\sub\b & c.txt" echo ok name with ampersand
>out\d\a.txt echo changed
call "%BIN%\unzip" -n -q -d out t.zip
findstr /x "changed" out\d\a.txt >NUL && echo ok -n kept
call "%BIN%\unzip" -o -q -d out t.zip d/a.txt
findstr /x "hello" out\d\a.txt >NUL && echo ok -o replaced
call "%BIN%\unzip" nosuch.zip 2>&1
echo rc %errorlevel%
call "%BIN%\zip" t2.zip 2>&1
echo rc %errorlevel%
echo == tar
call "%BIN%\tar" -czf t.tgz d
call "%BIN%\tar" -tzf t.tgz | sort
md x
call "%BIN%\tar" -xzf t.tgz -C x
fc /b d\a.txt x\d\a.txt >NUL && echo ok tar round trip
cd /d "%TEMP%"
rd /s /q "%W%"
