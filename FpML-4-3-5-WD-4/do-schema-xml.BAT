REM do-schema-xml.bat
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env

REM Merge all the schemas into one big file

cd xml
del *.*~
java -cp ..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\%TEMPDIR%\MERGED.$$$
cd ..


@echo on
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-main-4-3.$$$ -PARAM schema "fpml-main-4-3.xsd" -PARAM area "Main" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-doc-4-3.$$$ -PARAM schema "fpml-doc-4-3.xsd" -PARAM area "Doc" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-asset-4-3.$$$ -PARAM schema "fpml-asset-4-3.xsd" -PARAM area "Asset" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-msg-4-3.$$$ -PARAM schema "fpml-msg-4-3.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-ird-4-3.$$$ -PARAM schema "fpml-ird-4-3.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"
:fx
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-fx-4-3.$$$ -PARAM schema "fpml-fx-4-3.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"
rem goto end
:eqd
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqd-4-3.$$$ -PARAM schema "fpml-eqd-4-3.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"
rem goto end
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqs-4-3.$$$ -PARAM schema "fpml-eqs-4-3.xsd" -PARAM area "Equity Swap" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-cd-4-3.$$$ -PARAM schema "fpml-cd-4-3.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"
rem %XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-cm-4-3.$$$ -PARAM schema "fpml-cm-4-3.xsd" -PARAM area "Commodity Derivative" -PARAM date "%DATE%"
rem %XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-repo-4-3.$$$ -PARAM schema "fpml-repo-4-3.xsd" -PARAM area "Repo" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-bond-option-4-3.$$$ -PARAM schema "fpml-bond-option-4-3.xsd" -PARAM area "Bond Options" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-option-shared-4-3.$$$ -PARAM schema "fpml-option-shared-4-3.xsd" -PARAM area "Option Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-shared-4-3.$$$ -PARAM schema "fpml-shared-4-3.xsd" -PARAM area "Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-enum-4-3.$$$ -PARAM schema "fpml-enum-4-3.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"
rem new subschemas added in version 4.1
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eq-shared-4-3.$$$ -PARAM schema "fpml-eq-shared-4-3.xsd" -PARAM area "Equity Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-mktenv-4-3.$$$ -PARAM schema "fpml-mktenv-4-3.xsd" -PARAM area "Market Environment" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-4-3.$$$ -PARAM schema "fpml-posttrade-4-3.xsd" -PARAM area "Post-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-valuation-4-3.$$$ -PARAM schema "fpml-valuation-4-3.xsd" -PARAM area "Valuation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-pretrade-4-3.$$$ -PARAM schema "fpml-pretrade-4-3.xsd" -PARAM area "Pre-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-valuation-base-4-3.$$$ -PARAM schema "fpml-valuation-base-4-3.xsd" -PARAM area "Valuation Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-reporting-4-3.$$$ -PARAM schema "fpml-reporting-4-3.xsd" -PARAM area "Reporting" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-riskdef-4-3.$$$ -PARAM schema "fpml-riskdef-4-3.xsd" -PARAM area "Risk Definitions" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-tradeexec-4-3.$$$ -PARAM schema "fpml-tradeexec-4-3.xsd" -PARAM area "Trade Execution" -PARAM date "%DATE%"
rem new subschemas added in version 4.2
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-reconciliation-4-3.$$$ -PARAM schema "fpml-reconciliation-4-3.xsd" -PARAM area "Cashflow Matching and Portfolio Reconciliation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-return-swaps-4-3.$$$ -PARAM schema "fpml-return-swaps-4-3.xsd" -PARAM area "Return Swaps" -PARAM date "%DATE%"
rem new subschemas added in version 4.3
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-allocation-4-3.$$$ -PARAM schema "fpml-allocation-4-3.xsd" -PARAM area "Allocation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-confirmation-4-3.$$$ -PARAM schema "fpml-confirmation-4-3.xsd" -PARAM area "Confirmation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-contract-notification-4-3.$$$ -PARAM schema "fpml-contract-notification-4-3.xsd" -PARAM area "Contract Notification" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-credit-event-notification-4-3.$$$ -PARAM schema "fpml-credit-event-notification-4-3.xsd" -PARAM area "Credit Event Notification" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-matching-status-4-3.$$$ -PARAM schema "fpml-matching-status-4-3.xsd" -PARAM area "Matching Status" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-confirmation-4-3.$$$ -PARAM schema "fpml-posttrade-confirmation-4-3.xsd" -PARAM area "Post-trade Confirmation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-execution-4-3.$$$ -PARAM schema "fpml-posttrade-execution-4-3.xsd" -PARAM area "Post-trade Execution" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-negotiation-4-3.$$$ -PARAM schema "fpml-posttrade-negotiation-4-3.xsd" -PARAM area "Post-trade Negotiation" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-trade-notification-4-3.$$$ -PARAM schema "fpml-trade-notification-4-3.xsd" -PARAM area "Trade Notification" -PARAM date "%DATE%"

:end
@echo off
cd %TEMPDIR%
del fpml-*.xml
rename fpml-main-4-3.$$$  fpml-main-4-3.xml
rename fpml-doc-4-3.$$$  fpml-doc-4-3.xml
rename fpml-asset-4-3.$$$  fpml-asset-4-3.xml
rename fpml-msg-4-3.$$$  fpml-msg-4-3.xml
rename fpml-ird-4-3.$$$  fpml-ird-4-3.xml
rename fpml-fx-4-3.$$$  fpml-fx-4-3.xml
rename fpml-eqd-4-3.$$$  fpml-eqd-4-3.xml
rename fpml-eqs-4-3.$$$  fpml-eqs-4-3.xml
rename fpml-bond-option-4-3.$$$  fpml-bond-option-4-3.xml
rename fpml-option-shared-4-3.$$$  fpml-option-shared-4-3.xml
rename fpml-cd-4-3.$$$  fpml-cd-4-3.xml
rename fpml-cm-4-3.$$$  fpml-cm-4-3.xml
rename fpml-shared-4-3.$$$  fpml-shared-4-3.xml
rename fpml-enum-4-3.$$$  fpml-enum-4-3.xml
rename fpml-eq-shared-4-3.$$$  fpml-eq-shared-4-3.xml
rename fpml-mktenv-4-3.$$$  fpml-mktenv-4-3.xml
rename fpml-posttrade-4-3.$$$  fpml-posttrade-4-3.xml
rename fpml-valuation-4-3.$$$  fpml-valuation-4-3.xml
rename fpml-pretrade-4-3.$$$  fpml-pretrade-4-3.xml
rename fpml-valuation-base-4-3.$$$  fpml-valuation-base-4-3.xml
rename fpml-repo-4-3.$$$  fpml-repo-4-3.xml
rename fpml-reporting-4-3.$$$  fpml-reporting-4-3.xml
rename fpml-riskdef-4-3.$$$  fpml-riskdef-4-3.xml
rename fpml-tradeexec-4-3.$$$  fpml-tradeexec-4-3.xml
rename fpml-return-swaps-4-3.$$$  fpml-return-swaps-4-3.xml
rename fpml-reconciliation-4-3.$$$  fpml-reconciliation-4-3.xml
rename fpml-allocation-4-3.$$$  fpml-allocation-4-3.xml
rename fpml-confirmation-4-3.$$$  fpml-confirmation-4-3.xml
rename fpml-contract-notification-4-3.$$$  fpml-contract-notification-4-3.xml
rename fpml-credit-event-notification-4-3.$$$  fpml-credit-event-notification-4-3.xml
rename fpml-matching-status-4-3.$$$  fpml-matching-status-4-3.xml
rename fpml-posttrade-confirmation-4-3.$$$  fpml-posttrade-confirmation-4-3.xml
rename fpml-posttrade-execution-4-3.$$$  fpml-posttrade-execution-4-3.xml
rename fpml-posttrade-negotiation-4-3.$$$  fpml-posttrade-negotiation-4-3.xml
rename fpml-trade-notification-4-3.$$$  fpml-trade-notification-4-3.xml

rem ..\tidy -wrap 4096 -quiet -xml < fpml-main-4-3.$$$ > fpml-main-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-ird-4-3.$$$ > fpml-ird-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-fx-4-3.$$$ > fpml-fx-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqd-4-3.$$$ > fpml-eqd-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqs-4-3.$$$ > fpml-eqs-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-cd-4-3.$$$ > fpml-cd-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-cm-4-3.$$$ > fpml-cm-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-repo-4-3.$$$ > fpml-repo-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-shared-4-3.$$$ > fpml-shared-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-bond-option-4-3.$$$ > fpml-bond-option-4-3.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-option-shared-4-3.$$$ > fpml-option-shared-4-3.xml


erase *.$$$
cd ..
