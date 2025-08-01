@ECHO OFF
:AGAIN
del atp_exe.exe
del atpdll.dll
PATH=C:\MinGW\bin;%PATH%
cls
mingw32-make  
ECHO Fim.
pause
exit