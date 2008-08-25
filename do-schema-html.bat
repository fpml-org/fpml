@echo OFF
rem do-schema-html.bat
rem Originally Written by Andrew Jacobs, IBM, for ISDA, January 2003
rem Modified by Brian Lynn, Gem Soup LLC, for ISDA, May 2003
rem Copyright  ISDA, 2008

echo Do HTML for schema reference
echo ============================
rem set path, environmen variables
call env
REM Merge schema file into one big file

if not exist %TEMPDIR% md %TEMPDIR%
rem cd %SOURCEDIR%\schema
cd xml
del *.*~
java -cp ..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\%TEMPDIR%\MERGED.$$$
cd ..

@echo OFF
REM cd ..\%TEMPDIR%
REM rmdir /q /s images
REM mkdir images
rem cd ..

REM Generate each component section
REM Do it from project root directory to prevent some XALAN/XERCES errors with Java 1.4/Xalan 2.4.1
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-4). The value is set in env.bat
rem goto shared

@echo on
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-eq-shared-%TARGET_VER%.html -PARAM schema "fpml-eq-shared-%TARGET_VER%.xsd" -PARAM area "Equity Shared" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-mktenv-%TARGET_VER%.html -PARAM schema "fpml-mktenv-%TARGET_VER%.xsd" -PARAM area "Market Environment" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-%TARGET_VER%.html -PARAM schema "fpml-posttrade-%TARGET_VER%.xsd" -PARAM area "Post-trade" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-valuation-%TARGET_VER%.html -PARAM schema "fpml-valuation-%TARGET_VER%.xsd" -PARAM area "Pricing and Risk" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-pretrade-%TARGET_VER%.html -PARAM schema "fpml-pretrade-%TARGET_VER%.xsd" -PARAM area "Pre-trade" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-valuation-base-%TARGET_VER%.html -PARAM schema "fpml-valuation-base-%TARGET_VER%.xsd" -PARAM area "Pricing and Risk Shared" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-reporting-%TARGET_VER%.html -PARAM schema "fpml-reporting-%TARGET_VER%.xsd" -PARAM area "Reporting" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-riskdef-%TARGET_VER%.html -PARAM schema "fpml-riskdef-%TARGET_VER%.xsd" -PARAM area "Risk Definitions" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-tradeexec-%TARGET_VER%.html -PARAM schema "fpml-tradeexec-%TARGET_VER%.xsd" -PARAM area "Trade Execution" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-reconciliation-%TARGET_VER%.html -PARAM schema "fpml-reconciliation-%TARGET_VER%.xsd" -PARAM area "Cashflow Matching" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-allocation-%TARGET_VER%.html -PARAM schema "fpml-allocation-%TARGET_VER%.xsd" -PARAM area "Allocation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-confirmation-%TARGET_VER%.html -PARAM schema "fpml-confirmation-%TARGET_VER%.xsd" -PARAM area "Confirmation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-contract-notification-%TARGET_VER%.html -PARAM schema "fpml-contract-notification-%TARGET_VER%.xsd" -PARAM area "Contract Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-credit-event-notification-%TARGET_VER%.html -PARAM schema "fpml-credit-event-notification-%TARGET_VER%.xsd" -PARAM area "Credit Event Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-matching-status-%TARGET_VER%.html -PARAM schema "fpml-matching-status-%TARGET_VER%.xsd" -PARAM area "Matching Status" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-confirmation-%TARGET_VER%.html -PARAM schema "fpml-posttrade-confirmation-%TARGET_VER%.xsd" -PARAM area "Post-trade Confirmation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-execution-%TARGET_VER%.html -PARAM schema "fpml-posttrade-execution-%TARGET_VER%.xsd" -PARAM area "Post-trade Execution" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-negotiation-%TARGET_VER%.html -PARAM schema "fpml-posttrade-negotiation-%TARGET_VER%.xsd" -PARAM area "Post-trade Negotiation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-trade-notification-%TARGET_VER%.html -PARAM schema "fpml-trade-notification-%TARGET_VER%.xsd" -PARAM area "Trade Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"

%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-main-%TARGET_VER%.html -PARAM schema "fpml-main-%TARGET_VER%.xsd" -PARAM area "Main" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-asset-%TARGET_VER%.html -PARAM schema "fpml-asset-%TARGET_VER%.xsd" -PARAM area "Asset" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-doc-%TARGET_VER%.html -PARAM schema "fpml-doc-%TARGET_VER%.xsd" -PARAM area "Doc" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-msg-%TARGET_VER%.html -PARAM schema "fpml-msg-%TARGET_VER%.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"  -PARAM time "%TIME%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-ird-%TARGET_VER%.html -PARAM schema "fpml-ird-%TARGET_VER%.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-fx-%TARGET_VER%.html -PARAM schema "fpml-fx-%TARGET_VER%.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-eqd-%TARGET_VER%.html -PARAM schema "fpml-eqd-%TARGET_VER%.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"
:eqs
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-return-swaps-%TARGET_VER%.html -PARAM schema "fpml-return-swaps-%TARGET_VER%.xsd" -PARAM area "Return Swap" -PARAM date "%DATE%"  -PARAM time "%TIME%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-correlation-swaps-%TARGET_VER%.html -PARAM schema "fpml-correlation-swaps-%TARGET_VER%.xsd" -PARAM area "Correlation Swap" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-variance-swaps-%TARGET_VER%.html -PARAM schema "fpml-variance-swaps-%TARGET_VER%.xsd" -PARAM area "Variance Swap" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-dividend-swaps-%TARGET_VER%.html -PARAM schema "fpml-dividend-swaps-%TARGET_VER%.xsd" -PARAM area "Dividend Swap" -PARAM date "%DATE%"  -PARAM time "%TIME%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-loan-%TARGET_VER%.html -PARAM schema "fpml-loan-%TARGET_VER%.xsd" -PARAM area "Loan" -PARAM date "%DATE%"  -PARAM time "%TIME%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-cd-%TARGET_VER%.html -PARAM schema "fpml-cd-%TARGET_VER%.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-com-%TARGET_VER%.html -PARAM schema "fpml-com-%TARGET_VER%.xsd" -PARAM area "Commodity Derivative" -PARAM date "%DATE%" -PARAM time "%TIME%"
rem %XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-repo-%TARGET_VER%.html -PARAM schema "fpml-repo-%TARGET_VER%.xsd" -PARAM area "Repo" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-bond-option-%TARGET_VER%.html -PARAM schema "fpml-bond-option-%TARGET_VER%.xsd" -PARAM area "Bond Options" -PARAM date "%DATE%"  -PARAM time "%TIME%"

:shared
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-shared-%TARGET_VER%.html -PARAM schema "fpml-shared-%TARGET_VER%.xsd" -PARAM area "Shared" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-option-shared-%TARGET_VER%.html -PARAM schema "fpml-option-shared-%TARGET_VER%.xsd" -PARAM area "Option Shared" -PARAM date "%DATE%"  -PARAM time "%TIME%"
:enum
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-enum-%TARGET_VER%.html -PARAM schema "fpml-enum-%TARGET_VER%.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"  -PARAM time "%TIME%"

REM Copy images and other XML documentation

rem copy %SOURCEDIR%\images\*.* html\images
copy %SOURCEDIR%\*.css html
rem copy %SOURCDIR%\*.html html

REM Clean up

rem erase tmp\MERGED.$$$
:end
