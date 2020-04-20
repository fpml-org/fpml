@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
rem usage:
rem   check-dir-ms [dir] [logfile_prefix]

rem echo Check-dir-ms %1 %2
del /q %2_ms_*_errors.txt > NUL 2>&1
rem FOR %%I IN (%1\*.xml) DO call check-file-ms %1 %%~nI  %2_ms_%%~nI_errors.txt
FOR %%I IN (%1\*.xml) DO call check-file-ms %1 %%~nI  %2_ms_%%~nI
