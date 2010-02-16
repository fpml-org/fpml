@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2007
rem copyright ISDA, 2010
rem
rem Generate a version of the schema files with a version in the file name.
rem
rem Usage:
rem 	add-schema-versions [version]
rem
rem E.g.:
rem 	add-schema-versions 4-3
rem

call env

if EXIST %XMLDIR% goto clean
MD %XMLDIR%

:clean
del /q %XMLDIR%\*.*

set VERSION=%1
if "%VERSION%" == "" set VERSION=%TARGET_VER%

echo Generating version %VERSION% into %XMLDIR%

FOR %%I IN (%SOURCE_SCHEMA_DIR%\*.xsd) DO call add-schema-version %SOURCE_SCHEMA_DIR% %XMLDIR% %%~nI %VERSION%
