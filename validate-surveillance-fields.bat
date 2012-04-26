rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Dec 2010
rem copyright ISDA, 2010
rem
rem convert from a "flat" xml file to a csv file
rem
rem usage:
rem validate-products [sourcedir] [destdir] [filename] [headerfile]


rem set SRC=%1
rem set DESTDIR=%2
rem set FN=%3
rem set DESTFN=%3-flat
rem set HEADER=%4

set SRC=.
set DESTDIR=.
set FN=testtrade
set DESTFN=testtrade.txt

call env


set SCRIPTDIR=.
del /q %DESTDIR%\%DESTFN%.xml
%SAXON% %SRC%\%FN%.xml %SCRIPTDIR%\validate-surveillance-fields.xsl  >> %DESTDIR%\%DESTFN%.xml 

if errorlevel 1 del  %DESTDIR%\%DESTFN%.xml 

goto end

:end


