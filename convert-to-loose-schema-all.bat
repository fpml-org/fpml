rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Feb 2015
rem Copyright (c) 2002-2013
rem
rem Generate a version of the schema files with a version in the file name.
rem
rem Usage:
rem 	convert-to-loose-master-all [version] [view]
rem
rem E.g.:
rem 	convert-to-loose-master-all 4-3
rem


set VERSION=%1
set VIEW=%2
call env %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%
set DESTDIR=%XMLDIR%
if NOT "%VIEW%" == "" set DESTDIR=%XMLDIR%\%VIEW%

if EXIST %DESTDIR% goto clean
if not EXIST %XMLDIR% MD %XMLDIR%
MD %DESTDIR%

:clean
set SOURCE_SCHEMA_DIR=src\schema
del  %SOURCE_SCHEMA_DIR%\*.*~
set DESTDIR=src\schema_loose
del /q %DESTDIR%\*.*

echo Generating example of an extension
rem call gen-extension-schema-for-view %SOURCE_SCHEMA_DIR% %DESTDIR% example-extension %VERSION% %VIEW%

echo Generating version %VERSION% into %DESTDIR%

FOR %%I IN (%SOURCE_SCHEMA_DIR%\fpml-*.xsd) DO call convert-to-loose-master %SOURCE_SCHEMA_DIR% %DESTDIR% %%~nI %VERSION% %VIEW%

copy %SOURCE_SCHEMA_DIR%\xmldsig-core-schema.xsd %DESTDIR%

call tidy-schemas %DESTDIR%
