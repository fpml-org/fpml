@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem May. 2003
rem copyright ISDA, 2009
rem

echo "Generate image checking batch file"
java -jar extern\saxon.jar -o doImgChk.bat src\fpml-4-0-main.xml scripts\checkImages.xsl

echo "Run image checking batch file"
call doImgChk
echo "Done"
:end

rem set LOCALCLASSPATH=

