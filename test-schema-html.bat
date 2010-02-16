@echo OFF
rem do-schema-html.bat
rem Originally Written by Andrew Jacobs, IBM, for ISDA, January 2003
rem Modified by Brian Lynn, Gem Soup LLC, for ISDA, May 2003
rem copyright ISDA, 2010

echo Do HTML for schema reference
echo ============================
rem set path, environmen variables
call env
REM Merge schema file into one big file

if not exist %TEMPDIR% md %TEMPDIR%
cd %SOURCEDIR%\schema
del *.*~
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\%TEMPDIR%\MERGED.$$$
cd ..\..

@echo OFF
REM cd ..\%TEMPDIR%
REM rmdir /q /s images
REM mkdir images
rem cd ..

REM Generate each component section
REM Do it from project root directory to prevent some XALAN/XERCES errors with Java 1.4/Xalan 2.4.1

goto shared

@echo on
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-main-4-0.html -PARAM schema "fpml-main-4-0.xsd" -PARAM area "Main" -PARAM date "%DATE%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-msg-4-0.html -PARAM schema "fpml-msg-4-0.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-ird-4-0.html -PARAM schema "fpml-ird-4-0.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-fx-4-0.html -PARAM schema "fpml-fx-4-0.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-eqd-4-0.html -PARAM schema "fpml-eqd-4-0.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"
:eqs
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-eqs-4-0.html -PARAM schema "fpml-eqs-4-0.xsd" -PARAM area "Equity Swap" -PARAM date "%DATE%"
goto end
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-cd-4-0.html -PARAM schema "fpml-cd-4-0.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"

:shared
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-shared-4-0.html -PARAM schema "fpml-shared-4-0.xsd" -PARAM area "Shared" -PARAM date "%DATE%"
goto end
:enum
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-enum-4-0.html -PARAM schema "fpml-enum-4-0.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"

REM Copy images and other XML documentation

rem copy %SOURCEDIR%\images\*.* html\images
copy %SOURCEDIR%\*.css html
rem copy %SOURCDIR%\*.html html

REM Clean up

rem erase tmp\MERGED.$$$
:end
