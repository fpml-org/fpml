@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem Modified by Irina Yermakova, ISDA
rem July 2015
rem copyright ISDA, 2004-2015
rem
rem parameter ... directory (asset class) to check
rem eg.  check-dir eqd [ALL|SCHEMA|CODES] [logfile]

rem call xerces to check examples
rem then call msxsl to do the same (it's a little stricter)

rem set XERCESPATH=\apps\xerces-2_3_0\xercesImpl.jar;\apps\xerces-2_3_0\xercesSamples.jar
call env.bat

set CHECK=%2
if "%CHECK%" == "" set CHECK=ALL

set LOG=%3
if "%LOG%" == "" set LOG=%1
set LOGFILE=check_errors\%LOG:\=_%_errors.txt

set LOG_PREFIX=%3_
if "%3" == "" set LOG_PREFIX=

rem echo ==========================================================
echo Check %1 %LOGFILE% %LOG_PREFIX%

if exist %LOGFILE% del %LOGFILE%

rem hack to see if any xml files in the dir
:check_xml
set XML=
for %%I IN (%1\*.xml) DO set XML=1
rem if no xml files, skip checks and just recurse
if "%XML%" == "" goto recurse

if "%CHECK%" == "CODES" goto codes
"C:\software\jre1.8.0_311\bin\java" -cp %XERCESPATH% sax.Counter -n -v -s -f -dv %1/*.xml 2> %LOGFILE%>NUL
rem java -cp %XERCESPATH% dom.Counter -n -v -s -f xml/%1/*.xml
if not errorlevel 1 goto ms_val
echo Errors validating %1
type %LOGFILE%

:ms_val
set LOGP=check_errors\%LOG:\=_%

call check-dir-ms %1 %LOGP%
if "%CHECK%" == "SCHEMA" goto recurse

:codes
call check-schemes %1 %LOGP%

:recurse
rem recursively descend
FOR /d %%I IN (%1\*) DO call check-dir_remote %1\%%~nI %CHECK% %LOG_PREFIX%%%~nI
