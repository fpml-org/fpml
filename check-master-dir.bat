rem @echo off
echo check master dir:  %1 %2
rem Author:  Brian Lynn, GEM, Inc. for ISDA
rem Modified by Marc Gratacos, ISDA
rem Feb. 2015
rem copyright ISDA, 2004-2015
rem
rem parameter ... directory (asset class) to check
rem eg.  check-master-dir confirmation-view-examples [logfile]

rem call xerces to check examples
rem then call msxsl to do the same (it's a little stricter)

rem set XERCESPATH=\apps\xerces-2_3_0\xercesImpl.jar;\apps\xerces-2_3_0\xercesSamples.jar
call env.bat


set LOG=%2
if "%LOG%" == "" set LOG=%1
set LOGFILE=master_schema_errors\%LOG:\=_%_errors.txt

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

java -cp %XERCESPATH% sax.Counter -n -v -s -f -dv %1/*.xml 2> %LOGFILE%
rem java -cp %XERCESPATH% dom.Counter -n -v -s -f xml/%1/*.xml
echo Errors validating %1
type %LOGFILE%



:recurse
rem recursively descend
FOR /d %%I IN (%1\*) DO call check-master-dir %1\%%~nI %LOG_PREFIX%%%~nI
