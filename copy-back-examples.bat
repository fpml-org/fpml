@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2007
rem copyright ISDA, 2007
rem
rem Generate a version of the schema files with a version in the file name.
rem


FOR /d %%I IN (%xml%\*) DO xcopy /S /F /L /-Y xml\%%~nI src\%%~nI\examples
