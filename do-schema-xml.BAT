REM do-schema-xml.bat
REM Generate the XML documentation for the schema files (to be converted to PDF)
rem copyright ISDA, 2011
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
REM Merge all the schemas into one big file

cd xml
del *.*~
java -cp ..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\%TEMPDIR%\MERGED.$$$
cd ..


@echo on
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-main-%TARGET_VER%.$$$ -PARAM schema "fpml-main-%TARGET_VER%.xsd" -PARAM area "Main" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-doc-%TARGET_VER%.$$$ -PARAM schema "fpml-doc-%TARGET_VER%.xsd" -PARAM area "Doc" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-asset-%TARGET_VER%.$$$ -PARAM schema "fpml-asset-%TARGET_VER%.xsd" -PARAM area "Asset" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-msg-%TARGET_VER%.$$$ -PARAM schema "fpml-msg-%TARGET_VER%.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-ird-%TARGET_VER%.$$$ -PARAM schema "fpml-ird-%TARGET_VER%.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"
:fx
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-fx-%TARGET_VER%.$$$ -PARAM schema "fpml-fx-%TARGET_VER%.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"
rem goto end
:eqd
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqd-%TARGET_VER%.$$$ -PARAM schema "fpml-eqd-%TARGET_VER%.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"
rem goto end
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqs-%TARGET_VER%.$$$ -PARAM schema "fpml-eqs-%TARGET_VER%.xsd" -PARAM area "Equity Swap" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-cd-%TARGET_VER%.$$$ -PARAM schema "fpml-cd-%TARGET_VER%.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-com-%TARGET_VER%.$$$ -PARAM schema "fpml-com-%TARGET_VER%.xsd" -PARAM area "Commodity Derivative" -PARAM date "%DATE%"
rem %XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-repo-%TARGET_VER%.$$$ -PARAM schema "fpml-repo-%TARGET_VER%.xsd" -PARAM area "Repo" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-bond-option-%TARGET_VER%.$$$ -PARAM schema "fpml-bond-option-%TARGET_VER%.xsd" -PARAM area "Bond Options" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-option-shared-%TARGET_VER%.$$$ -PARAM schema "fpml-option-shared-%TARGET_VER%.xsd" -PARAM area "Option Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-shared-%TARGET_VER%.$$$ -PARAM schema "fpml-shared-%TARGET_VER%.xsd" -PARAM area "Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-enum-%TARGET_VER%.$$$ -PARAM schema "fpml-enum-%TARGET_VER%.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"
rem new subschemas added in version 4.1
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eq-shared-%TARGET_VER%.$$$ -PARAM schema "fpml-eq-shared-%TARGET_VER%.xsd" -PARAM area "Equity Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-mktenv-%TARGET_VER%.$$$ -PARAM schema "fpml-mktenv-%TARGET_VER%.xsd" -PARAM area "Market Environment" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-%TARGET_VER%.$$$ -PARAM schema "fpml-posttrade-%TARGET_VER%.xsd" -PARAM area "Post-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-valuation-%TARGET_VER%.$$$ -PARAM schema "fpml-valuation-%TARGET_VER%.xsd" -PARAM area "Valuation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-pretrade-%TARGET_VER%.$$$ -PARAM schema "fpml-pretrade-%TARGET_VER%.xsd" -PARAM area "Pre-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-valuation-base-%TARGET_VER%.$$$ -PARAM schema "fpml-valuation-base-%TARGET_VER%.xsd" -PARAM area "Valuation Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-reporting-%TARGET_VER%.$$$ -PARAM schema "fpml-reporting-%TARGET_VER%.xsd" -PARAM area "Reporting" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-riskdef-%TARGET_VER%.$$$ -PARAM schema "fpml-riskdef-%TARGET_VER%.xsd" -PARAM area "Risk Definitions" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-tradeexec-%TARGET_VER%.$$$ -PARAM schema "fpml-tradeexec-%TARGET_VER%.xsd" -PARAM area "Trade Execution" -PARAM date "%DATE%"
rem new subschemas added in version 4.2
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-reconciliation-%TARGET_VER%.$$$ -PARAM schema "fpml-reconciliation-%TARGET_VER%.xsd" -PARAM area "Cashflow Matching and Portfolio Reconciliation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-return-swaps-%TARGET_VER%.$$$ -PARAM schema "fpml-return-swaps-%TARGET_VER%.xsd" -PARAM area "Return Swaps" -PARAM date "%DATE%"
rem new subschemas added in version 4.3
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-allocation-%TARGET_VER%.$$$ -PARAM schema "fpml-allocation-%TARGET_VER%.xsd" -PARAM area "Allocation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-confirmation-%TARGET_VER%.$$$ -PARAM schema "fpml-confirmation-%TARGET_VER%.xsd" -PARAM area "Confirmation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-contract-notification-%TARGET_VER%.$$$ -PARAM schema "fpml-contract-notification-%TARGET_VER%.xsd" -PARAM area "Contract Notification" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-credit-event-notification-%TARGET_VER%.$$$ -PARAM schema "fpml-credit-event-notification-%TARGET_VER%.xsd" -PARAM area "Credit Event Notification" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-matching-status-%TARGET_VER%.$$$ -PARAM schema "fpml-matching-status-%TARGET_VER%.xsd" -PARAM area "Matching Status" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-confirmation-%TARGET_VER%.$$$ -PARAM schema "fpml-posttrade-confirmation-%TARGET_VER%.xsd" -PARAM area "Post-trade Confirmation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-execution-%TARGET_VER%.$$$ -PARAM schema "fpml-posttrade-execution-%TARGET_VER%.xsd" -PARAM area "Post-trade Execution" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-negotiation-%TARGET_VER%.$$$ -PARAM schema "fpml-posttrade-negotiation-%TARGET_VER%.xsd" -PARAM area "Post-trade Negotiation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-trade-notification-%TARGET_VER%.$$$ -PARAM schema "fpml-trade-notification-%TARGET_VER%.xsd" -PARAM area "Trade Notification" -PARAM date "%DATE%"
rem new subschemas added in version 4.3 LCWD-2
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-correlation-swaps-%TARGET_VER%.$$$ -PARAM schema "fpml-correlation-swaps-%TARGET_VER%.xsd" -PARAM area "Correlation Swaps" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-variance-swaps-%TARGET_VER%.$$$ -PARAM schema "fpml-variance-swaps-%TARGET_VER%.xsd" -PARAM area "Variance Swaps" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-dividend-swaps-%TARGET_VER%.$$$ -PARAM schema "fpml-dividend-swaps-%TARGET_VER%.xsd" -PARAM area "Dividend Swaps" -PARAM date "%DATE%"
rem new subschemas added in version 4.4 WD
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-loan-%TARGET_VER%.$$$ -PARAM schema "fpml-loan-%TARGET_VER%.xsd" -PARAM area "Loan" -PARAM date "%DATE%"
:end
@echo off
cd %TEMPDIR%
del fpml-*.xml
rename fpml-main-%TARGET_VER%.$$$  fpml-main-%TARGET_VER%.xml
rename fpml-doc-%TARGET_VER%.$$$  fpml-doc-%TARGET_VER%.xml
rename fpml-asset-%TARGET_VER%.$$$  fpml-asset-%TARGET_VER%.xml
rename fpml-msg-%TARGET_VER%.$$$  fpml-msg-%TARGET_VER%.xml
rename fpml-ird-%TARGET_VER%.$$$  fpml-ird-%TARGET_VER%.xml
rename fpml-fx-%TARGET_VER%.$$$  fpml-fx-%TARGET_VER%.xml
rename fpml-eqd-%TARGET_VER%.$$$  fpml-eqd-%TARGET_VER%.xml
rename fpml-eqs-%TARGET_VER%.$$$  fpml-eqs-%TARGET_VER%.xml
rename fpml-bond-option-%TARGET_VER%.$$$  fpml-bond-option-%TARGET_VER%.xml
rename fpml-option-shared-%TARGET_VER%.$$$  fpml-option-shared-%TARGET_VER%.xml
rename fpml-cd-%TARGET_VER%.$$$  fpml-cd-%TARGET_VER%.xml
rename fpml-com-%TARGET_VER%.$$$  fpml-com-%TARGET_VER%.xml
rename fpml-shared-%TARGET_VER%.$$$  fpml-shared-%TARGET_VER%.xml
rename fpml-enum-%TARGET_VER%.$$$  fpml-enum-%TARGET_VER%.xml
rename fpml-eq-shared-%TARGET_VER%.$$$  fpml-eq-shared-%TARGET_VER%.xml
rename fpml-mktenv-%TARGET_VER%.$$$  fpml-mktenv-%TARGET_VER%.xml
rename fpml-posttrade-%TARGET_VER%.$$$  fpml-posttrade-%TARGET_VER%.xml
rename fpml-valuation-%TARGET_VER%.$$$  fpml-valuation-%TARGET_VER%.xml
rename fpml-pretrade-%TARGET_VER%.$$$  fpml-pretrade-%TARGET_VER%.xml
rename fpml-valuation-base-%TARGET_VER%.$$$  fpml-valuation-base-%TARGET_VER%.xml
rename fpml-repo-%TARGET_VER%.$$$  fpml-repo-%TARGET_VER%.xml
rename fpml-reporting-%TARGET_VER%.$$$  fpml-reporting-%TARGET_VER%.xml
rename fpml-riskdef-%TARGET_VER%.$$$  fpml-riskdef-%TARGET_VER%.xml
rename fpml-tradeexec-%TARGET_VER%.$$$  fpml-tradeexec-%TARGET_VER%.xml
rename fpml-return-swaps-%TARGET_VER%.$$$  fpml-return-swaps-%TARGET_VER%.xml
rename fpml-correlation-swaps-%TARGET_VER%.$$$  fpml-correlation-swaps-%TARGET_VER%.xml
rename fpml-variance-swaps-%TARGET_VER%.$$$  fpml-variance-swaps-%TARGET_VER%.xml
rename fpml-dividend-swaps-%TARGET_VER%.$$$  fpml-dividend-swaps-%TARGET_VER%.xml
rename fpml-reconciliation-%TARGET_VER%.$$$  fpml-reconciliation-%TARGET_VER%.xml
rename fpml-allocation-%TARGET_VER%.$$$  fpml-allocation-%TARGET_VER%.xml
rename fpml-confirmation-%TARGET_VER%.$$$  fpml-confirmation-%TARGET_VER%.xml
rename fpml-contract-notification-%TARGET_VER%.$$$  fpml-contract-notification-%TARGET_VER%.xml
rename fpml-credit-event-notification-%TARGET_VER%.$$$  fpml-credit-event-notification-%TARGET_VER%.xml
rename fpml-matching-status-%TARGET_VER%.$$$  fpml-matching-status-%TARGET_VER%.xml
rename fpml-posttrade-confirmation-%TARGET_VER%.$$$  fpml-posttrade-confirmation-%TARGET_VER%.xml
rename fpml-posttrade-execution-%TARGET_VER%.$$$  fpml-posttrade-execution-%TARGET_VER%.xml
rename fpml-posttrade-negotiation-%TARGET_VER%.$$$  fpml-posttrade-negotiation-%TARGET_VER%.xml
rename fpml-trade-notification-%TARGET_VER%.$$$  fpml-trade-notification-%TARGET_VER%.xml
rename fpml-loan-%TARGET_VER%.$$$  fpml-loan-%TARGET_VER%.xml

rem ..\tidy -wrap 4096 -quiet -xml < fpml-main-%TARGET_VER%.$$$ > fpml-main-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-ird-%TARGET_VER%.$$$ > fpml-ird-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-fx-%TARGET_VER%.$$$ > fpml-fx-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqd-%TARGET_VER%.$$$ > fpml-eqd-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqs-%TARGET_VER%.$$$ > fpml-eqs-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-cd-%TARGET_VER%.$$$ > fpml-cd-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-cm-%TARGET_VER%.$$$ > fpml-cm-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-repo-%TARGET_VER%.$$$ > fpml-repo-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-shared-%TARGET_VER%.$$$ > fpml-shared-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-bond-option-%TARGET_VER%.$$$ > fpml-bond-option-%TARGET_VER%.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-option-shared-%TARGET_VER%.$$$ > fpml-option-shared-%TARGET_VER%.xml


erase *.$$$
cd ..
