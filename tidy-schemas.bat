rem copyright ISDA, 2010
@echo off
set CURDIR="%~dp0"

echo TIDY %1 FROM %CURDIR%
cd %CURDIR%%1

del /s /q *.*~
FOR %%I IN (*.xsd) DO call %CURDIR%tidy-example.bat %%~nI.xsd 

del /q $*.xsd

cd %CURDIR%
