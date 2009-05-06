@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003-2009
rem
rem usage:
rem   check-dir-ms [dir] [logfile_prefix]

echo Check-dir-ms %1 %2
del /q %2_ms_*_errors.txt
FOR %%I IN (%1\*.xml) DO call check-file-ms %1 %%~nI  %2_ms_%%~nI_errors.txt
