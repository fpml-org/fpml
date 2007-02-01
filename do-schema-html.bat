@echo OFF
rem do-schema-html.bat
rem Originally Written by Andrew Jacobs, IBM, for ISDA, January 2003
rem Modified by Brian Lynn, Gem Soup LLC, for ISDA, May 2003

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

rem goto shared

@echo on
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-eq-shared-4-3.html -PARAM schema "fpml-eq-shared-4-3.xsd" -PARAM area "Equity Shared" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-mktenv-4-3.html -PARAM schema "fpml-mktenv-4-3.xsd" -PARAM area "Market Environment" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-4-3.html -PARAM schema "fpml-posttrade-4-3.xsd" -PARAM area "Post-trade" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-valuation-4-3.html -PARAM schema "fpml-valuation-4-3.xsd" -PARAM area "Pricing and Risk" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-pretrade-4-3.html -PARAM schema "fpml-pretrade-4-3.xsd" -PARAM area "Pre-trade" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-valuation-base-4-3.html -PARAM schema "fpml-valuation-base-4-3.xsd" -PARAM area "Pricing and Risk Shared" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-reporting-4-3.html -PARAM schema "fpml-reporting-4-3.xsd" -PARAM area "Reporting" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-riskdef-4-3.html -PARAM schema "fpml-riskdef-4-3.xsd" -PARAM area "Risk Definitions" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-tradeexec-4-3.html -PARAM schema "fpml-tradeexec-4-3.xsd" -PARAM area "Trade Execution" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-cashflow-matching-4-3.html -PARAM schema "fpml-cashflow-matching-4-3.xsd" -PARAM area "Cashflow Matching" -PARAM date "%DATE%" -PARAM time "%TIME%"

%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-allocation-4-3.html -PARAM schema "fpml-allocation-4-3.xsd" -PARAM area "Allocation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-confirmation-4-3.html -PARAM schema "fpml-confirmation-4-3.xsd" -PARAM area "Confirmation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-contract-notification-4-3.html -PARAM schema "fpml-contract-notification-4-3.xsd" -PARAM area "Contract Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-credit-event-notification-4-3.html -PARAM schema "fpml-credit-event-notification-4-3.xsd" -PARAM area "Credit Event Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-matching-status-4-3.html -PARAM schema "fpml-matching-status-4-3.xsd" -PARAM area "Matching Status" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-confirmation-4-3.html -PARAM schema "fpml-posttrade-confirmation-4-3.xsd" -PARAM area "Post-trade Confirmation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-execution-4-3.html -PARAM schema "fpml-posttrade-execution-4-3.xsd" -PARAM area "Post-trade Execution" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-posttrade-negotiation-4-3.html -PARAM schema "fpml-posttrade-negotiation-4-3.xsd" -PARAM area "Post-trade Negotiation" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-trade-notification-4-3.html -PARAM schema "fpml-trade-notification-4-3.xsd" -PARAM area "Trade Notification" -PARAM date "%DATE%" -PARAM time "%TIME%"

%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-main-4-3.html -PARAM schema "fpml-main-4-3.xsd" -PARAM area "Main" -PARAM date "%DATE%" -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-asset-4-3.html -PARAM schema "fpml-asset-4-3.xsd" -PARAM area "Asset" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-doc-4-3.html -PARAM schema "fpml-doc-4-3.xsd" -PARAM area "Doc" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN %TEMPDIR%\MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLDIR%\fpml-msg-4-3.html -PARAM schema "fpml-msg-4-3.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"  -PARAM time "%TIME%"

%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-ird-4-3.html -PARAM schema "fpml-ird-4-3.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-fx-4-3.html -PARAM schema "fpml-fx-4-3.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-eqd-4-3.html -PARAM schema "fpml-eqd-4-3.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"
:eqs
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-return-swaps-4-3.html -PARAM schema "fpml-return-swaps-4-3.xsd" -PARAM area "Return Swap" -PARAM date "%DATE%"  -PARAM time "%TIME%"
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-cd-4-3.html -PARAM schema "fpml-cd-4-3.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"  -PARAM time "%TIME%"

:shared
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-shared-4-3.html -PARAM schema "fpml-shared-4-3.xsd" -PARAM area "Shared" -PARAM date "%DATE%"  -PARAM time "%TIME%"
:enum
%XALAN% -HTML -IN tmp\MERGED.$$$ -XSL scripts\gen-schema-html.xsl -OUT html\fpml-enum-4-3.html -PARAM schema "fpml-enum-4-3.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"  -PARAM time "%TIME%"

REM Copy images and other XML documentation

rem copy %SOURCEDIR%\images\*.* html\images
copy %SOURCEDIR%\*.css html
rem copy %SOURCDIR%\*.html html

REM Clean up

rem erase tmp\MERGED.$$$
:end
