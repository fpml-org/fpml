rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Sept 2017
rem Copyright (c) 2002-2017
rem
rem convert flat representation to ISO 20022 RTS 22 format  
rem
rem usage:
rem rpt-conv-rts22 [sourcedir] [destdir] [filename]

call env.bat
set SRC=%1
set DESTDIR=%2
set FN=%3

set DESTFN=%FN%

echo Generate ver %SRC%\%FN% to %DESTDIR%\%DESTFN% 

%SAXON8%  -o %DESTDIR%\%DESTFN%.xml %SRC%/%FN%.xml %SCRIPTDIR%\recordkeeping-convert-to-rts22-iso20022.xsl 

if errorlevel 1 del  %DESTDIR%\%DESTFN%.xml 
