@echo off
rem Created: November 2007.
rem Copyright 2007
call env

rem copy CSS
echo ---------------------
echo Copying CSS
echo ---------------------
copy %SOURCEDIR%\*.css html

:end
