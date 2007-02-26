@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem Modified by Marc Gratacos, ISDA
rem March. 2004
rem copyright ISDA, 2004-2007
rem
rem parameter ... directory (asset class) to check
rem eg.  check-dir eqd [logfile]

rem call xerces to check examples
rem then call msxsl to do the same (it's a little stricter)

rem set XERCESPATH=\apps\xerces-2_3_0\xercesImpl.jar;\apps\xerces-2_3_0\xercesSamples.jar
call env.bat

set LOG=%2
if "%LOG%" == "" set LOG=%1
set LOGFILE=schema_errors\%LOG:\=_%_errors.txt

set LOG_PREFIX=%2_
if "%2" == "" set LOG_PREFIX=

echo ==========================================================
echo Check %1 %LOGFILE% %LOG_PREFIX%

if exist %LOGFILE% del %LOGFILE%

rem hack to see if any xml files in the dir
:check_xml
set XML=
for %%I IN (%1\*.xml) DO set XML=1
rem if no xml files, skip checks and just recurse
if "%XML%" == "" goto recurse

java -cp %XERCESPATH% sax.Counter -n -v -s -f %1/*.xml 2> %LOGFILE%
rem java -cp %XERCESPATH% dom.Counter -n -v -s -f xml/%1/*.xml
if not errorlevel 1 goto ms_val
echo Errors validating %1
type %LOGFILE%

:ms_val
set LOGP=schema_errors\%LOG:\=_%
call check-dir-ms %1 %LOGP%
call check-schemes %1 %LOGP%

:recurse
rem recursively descend
FOR /d %%I IN (%1\*) DO call check-dir %1\%%~nI %LOG_PREFIX%%%~nI
