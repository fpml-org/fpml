rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Oct 2015
rem Copyright (c) 2002-2015
rem
rem convert a legacy transparency message to a public disclosure message
rem
rem usage:
rem trans-conv-public-disclosure [sourcedir] [destdir] [filename] [target_file_name]

call env.bat transparency
set SRC=%1
set DESTDIR=%2
set FN=%3
set DESTFN=%4

echo Generate ver %SRC%\%FN% to %DESTDIR%\%DESTFN% 

rem echo on
%SAXON8%  -o %DESTDIR%\%DESTFN%.xml %SRC%/%FN%.xml %SCRIPTDIR%\transparency-convert-to-public-disc.xsl version="%TARGET_VER%"
rem echo off

if errorlevel 1 del  %DESTDIR%\%DESTFN%.xml 
