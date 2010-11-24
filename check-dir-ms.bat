@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2010
rem

rem call svgtojpeg for each file (w/o extension) in %1 directory
FOR %%I IN (xml\%1\*.xml) DO call check-file-ms %1 %%~nI 
