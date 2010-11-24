@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2010
rem

rem call xerces to check examples
set XERCESPATH=\apps\xerces-2_3_0\xercesImpl.jar;\apps\xerces-2_3_0\xercesSamples.jar
call copyXml.bat
call deltildes.bat
echo Check eqd
java -cp %XERCESPATH% sax.Counter -v -s -f xml/eqd/*.xml 2> eqderr.txt
