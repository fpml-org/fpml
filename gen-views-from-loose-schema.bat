@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2007
rem Copyright (c) 2002-2013
rem
rem Generate a version of the schema files with a version in the file name.
rem
rem Usage:
rem 	gen-views-from-loose-master [version] [view]
rem
rem E.g.:
rem 	gen-views-from-loose-master 4-3
rem


set VERSION=%1
set VIEW=%2
call env %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%

set DESTDIR=xml_new
if NOT "%VIEW%" == "" set DESTDIR=xml_new\%VIEW%

if EXIST %DESTDIR% goto clean
if not EXIST %DESTDIR% MD %DESTDIR%
MD %DESTDIR%

:clean
del /q %DESTDIR%\*.*

set SOURCE_DIR=src\schema_loose
echo Generating example of an extension
call gen-extension-schema-for-view %SOURCE_DIR% %DESTDIR% example-extension %VERSION% %VIEW%

echo Generating version %VERSION% into %DESTDIR%

FOR %%I IN (%SOURCE_DIR%\fpml-*.xsd) DO call add-schema-version %SOURCE_DIR% %DESTDIR% %%~nI %VERSION% %VIEW%

copy %SOURCE_DIR%\xmldsig-core-schema.xsd %DESTDIR%

call tidy-schemas %DESTDIR%
