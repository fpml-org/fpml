@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2007
rem Copyright (c) 2002-2013
rem
rem Generate a version of the schema files with no version in the file name.
rem

call env.bat

set VER=%SOURCEDIR%\schema-versioned
set NONVER=%SOURCE_SCHEMA_DIR%
IF EXIST %VER% GOTO strip
mkdir %VER%
copy %NONVER%\*.xsd %VER%
del /q %NONVER%\*.xsd

:strip
FOR %%I IN (%VER%\*.xsd) DO call strip-schema-version %VER% %NONVER% %%~nI 
