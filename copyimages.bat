@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003
rem
echo Copy Image Files
echo ================
call env
set TARGET=%HTMLDIR%\images

rem clear out the directory
if exist %TARGET% rd /s /q %TARGET%
md %TARGET%

rem copy files from source to images directory

copy src\*.gif %TARGET%
xcopy /i /q /y  src\cd\images %TARGET%\cd
xcopy /i /q /y  src\ird\images %TARGET%\ird
xcopy /i /q /y  src\fx\images %TARGET%\fx
xcopy /i /q /y  src\eqd\images %TARGET%\eqd
xcopy /i /q /y  src\eqs\images %TARGET%\eqs
xcopy /i /q /y  src\main\images %TARGET%\main
rem xcopy /i /q /y  src\arch\images %TARGET%\arch
xcopy /i /q /y  src\msg\images %TARGET%\msg
xcopy /i /q /y  src\pr\images %TARGET%\pr
xcopy /i /q /y  src\images %TARGET%
xcopy /i /q /y  src\images %HTMLDIR%\svg
