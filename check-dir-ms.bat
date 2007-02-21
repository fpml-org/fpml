@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003-2007
rem

rem call svgtojpeg for each file (w/o extension) in %1 directory
FOR %%I IN (%1\*.xml) DO call check-file-ms %1 %%~nI 
