@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem July, 2015
rem Copyright (c) 2002-2015
rem
rem Check a generated schema for conformance with FpML architecture rules.
rem
rem usage:
rem check-schema [filename] [sourcedir] [outputdir] 

call env.bat
set FN=%1

if "%FN%" == "xmldsig-core-schema" goto end

set SRC=%2
if "%SRC%" == "" set SRC=xml
set DESTDIR=%3

echo Check %SRC%\%FN% 

call env

%XALAN% -IN %SRC%/%FN%.xsd -XSL %SCRIPTDIR%\check-schema.xsl -OUT %DESTDIR%\%FN%.txt -PARAM file %FN%

rem if errorlevel 1 del  %DESTDIR%\%DESTFN%.xml 

:end
