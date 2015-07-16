@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
rem Usage:
rem checkImages [view]

set VIEW=%1
if "%VIEW%" == "" goto all
goto run

:all
call checkimages confirmation
call checkimages reporting
call checkimages recordkeeping
call checkimages transparency
call checkimages legal
call checkimages pretrade

goto end

:run

echo "Generate image checking batch file"
java -jar extern\saxon.jar -o doImgChk.bat src\fpml-main.xml scripts\checkImages.xsl view="%VIEW%"

echo "Run image checking batch file"
call doImgChk
echo "Done"
:end

rem set LOCALCLASSPATH=

