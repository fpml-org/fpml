rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem Copyright (c) 2002-2012
rem
rem Generate a version of a schema file with no version in the file name.
rem
rem usage:
rem strip-schema-version [sourcedir] [destdir] [filename]

set SRC=%1
set DESTDIR=%2
set FN=%3
set DESTFN=%FN:~0,-4%

if "%FN%" == "xmldsig-core-schema" goto copyfile

echo Strip %SRC%\%FN% to %DESTDIR%\%DESTFN%

call env

rem %XALAN% -IN %SRC%/%FN%.xsd -XSL %SCRIPTDIR%\strip-version.xsl -OUT %DESTDIR%\%DESTFN%.xsd

rem \j2sdk1.4.2_02\bin\java -jar extern\saxon.jar -o %DESTDIR%\%DESTFN%.xsd %SRC%\%FN%.xsd %SCRIPTDIR%\strip-version.xsl 

rem Must use saxon to copy namespaces properly !

%SAXON% -o %DESTDIR%\%DESTFN%.xsd %SRC%\%FN%.xsd %SCRIPTDIR%\strip-version.xsl 

goto end
:copyfile
echo Copy %SRC%\%FN%.xsd to %DESTDIR%\%FN%.xsd 
copy /y %SRC%\%FN%.xsd %DESTDIR%\%FN%.xsd 

:end

