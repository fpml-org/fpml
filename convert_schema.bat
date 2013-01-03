@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem Jan. 2007
rem Copyright (c) 2002-2013
rem

set FN=%1
if "%FN%"=="" set FN=fpml-shared-5-0.xsd
echo convert schema file %FN%

set SOURCE=source
set DEST=%2
if "%DEST%"=="" set DEST=confirmation

\j2sdk1.4.2_02\bin\java -jar extern\saxon.jar -o %DEST%\%FN% %SOURCE%\%FN% scripts\add-version.xsl view=%DEST% current.date="%DATE%"

:end

rem set LOCALCLASSPATH=

