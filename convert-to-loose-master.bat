rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Feb 2015
rem Copyright (c) 2002-2013
rem
rem Generate a version of a schema file with a version in the file name,
rem from one with none.
rem
rem usage:
rem add-schema-version [sourcedir] [destdir] [filename] [ver] [view]


set SRC=%1
set DESTDIR=%2
set FN=%3
set VER=%4
set VIEW=%5

call env
if "%VER%" == "" set VER=%TARGET_VER%


set DESTFN=%FN%

if "%FN%" == "xmldsig-core-schema" goto copyfile

echo Add ver %SRC%\%FN% to %DESTDIR%\%DESTFN%

set VIEW_PARAM=
if not "%VIEW%" == "" set VIEW_PARAM=view=%VIEW%


rem %XALAN% -IN %SRC%/%FN%.xsd -XSL %SCRIPTDIR%\convert-to-loose.xsl -OUT %DESTDIR%\%DESTFN%.xsd -PARAM version %VER%
rem \j2sdk1.4.2_02\bin\java -jar extern\saxon.jar -o %DESTDIR%\%DESTFN%.xsd %SRC%\%FN%.xsd %SCRIPTDIR%\convert-to-loose.xsl version=%VER%

rem must use saxon to copy namespaces

rem echo %SAXON% -o %DESTDIR%\%DESTFN%.xsd %SRC%\%FN%.xsd %SCRIPTDIR%\convert-to-loose.xsl version=%VER% %VIEW_PARAM%
rem %SAXON% -o %DESTDIR%\%DESTFN%.xsd %SRC%\%FN%.xsd %SCRIPTDIR%\convert-to-loose.xsl version=%VER% %VIEW_PARAM%
%SAXON% %SRC%\%FN%.xsd %SCRIPTDIR%\convert-to-loose.xsl version=%VER% %VIEW_PARAM% current.date="%DATE%" >> %DESTDIR%\%DESTFN%.xsd 

if errorlevel 1 del  %DESTDIR%\%DESTFN%.xsd 

goto end
:copyfile
echo Copy %SRC%\%FN%.xsd to %DESTDIR%\%FN%.xsd
copy /y %SRC%\%FN%.xsd %DESTDIR%\%FN%.xsd 

:end


