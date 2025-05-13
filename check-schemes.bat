@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem Copyright (c) 2002-2015
rem
rem Usage:  check-schemes [dir] [logfile_prefix]

rem echo Check-schemes %1, log to: %2
del /q %2_tmp_*.txt>nul 2>&1
if exist %2_scheme.txt del /q %2_scheme.txt>nul 2>&1
FOR %%I IN (%1\*.xml) DO call check-scheme %1 %%~nI %2_tmp_%%~nI.txt
copy %2_tmp_*.txt  %2_scheme.txt>nul
del /q %2_tmp_*.txt>nul
