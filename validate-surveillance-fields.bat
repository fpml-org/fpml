@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Dec 2010
rem Copyright (c) 2002-2013
rem
rem convert from a "flat" xml file to a csv file
rem
rem usage:
rem validate-surveillance-fields [sourcedir] [destdir] [filename] 


set SRC=%1
set DESTDIR=%2
set FN=%3
set DESTFN=%3.txt

if "%SRC%" == "" set SRC=.
if "%DESTDIR%" == "" set DESTDIR=.
if "%FN%" == "" set FN=testtrade
if "%DESTFN%"== "" set DESTFN=testtrade.txt

call env


if "%SCRIPTDIR%" == "" set SCRIPTDIR=.
del /q %DESTDIR%\%DESTFN%
%SAXON% %SRC%\%FN%.xml %SCRIPTDIR%\validate-surveillance-fields.xsl  > %DESTDIR%\%DESTFN% 

if errorlevel 1 del  %DESTDIR%\%DESTFN%.xml 

goto end

:end


