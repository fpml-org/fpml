@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  May., 2003.
rem Copyright (c) 2002-2015, ISDA
rem
rem Clean up generated stuff
echo Clean Generated directories
rem
rem set up paths
call env

rem clean html directory
if exist %HTMLDIR% rd /s /q %HTMLDIR%

rem clean xml directory
if exist %XMLDIR% rd /s /q %XMLDIR%

rem clean temporary directory
if exist %TEMPDIR% rd /s /q %TEMPDIR%

rem clean pdf directory
if exist %PDFDIR% rd /s /q %PDFDIR%

