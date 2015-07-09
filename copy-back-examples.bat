@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
rem Generate a version of the schema files with a version in the file name.
rem


FOR /d %%I IN (xml\*) DO xcopy /S /Y xml\%%~nI src\%%~nI\examples
