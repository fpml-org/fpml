rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem Copyright (c) 2002-2015
rem
rem Generate a version of a schema file with a version in the file name,
rem from one with none.
rem
rem usage:
rem update-example-version [sourcedir] [destdir] [filename] [ver] [bump-level]

call env.bat
set SRC=%1
set DESTDIR=%2
set FN=%3
set VER=%4
set BUMP=%5

set DESTFN=%FN%

echo Add ver %SRC%\%FN% to %DESTDIR%\%DESTFN%

call env %VIEW%
if "%VER%" == "" set VER=%TARGET_VER%

rem echo %XALAN% -IN %SRC%/%FN%.xml -XSL %SCRIPTDIR%\add-version.xsl -OUT %DESTDIR%\%DESTFN%.xml -PARAM version "%VER%" -PARAM bump.level %BUMP%
%XALAN% -IN %SRC%/%FN%.xml -XSL %SCRIPTDIR%\add-version.xsl -OUT %DESTDIR%\%DESTFN%.xml -PARAM version "%VER%" -PARAM bump.level %BUMP%
rem
rem %SAXON% -o %DESTDIR%\%DESTFN%.xml %SRC%/%FN%.xml %SCRIPTDIR%\add-version.xsl version="%VER%" current.date="%DATE%" bump.level=%BUMP%

