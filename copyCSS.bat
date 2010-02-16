@echo off
rem Created: November 2007.
rem copyright ISDA, 2010
call env

rem copy CSS
echo ---------------------
echo Copying CSS
echo ---------------------
copy %SOURCEDIR%\*.css html

:end
