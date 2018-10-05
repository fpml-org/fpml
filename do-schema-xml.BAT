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
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-main-4-2.$$$ -PARAM schema "fpml-main-4-2.xsd" -PARAM area "Main" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-doc-4-2.$$$ -PARAM schema "fpml-doc-4-2.xsd" -PARAM area "Doc" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-asset-4-2.$$$ -PARAM schema "fpml-asset-4-2.xsd" -PARAM area "Asset" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-msg-4-2.$$$ -PARAM schema "fpml-msg-4-2.xsd" -PARAM area "Messaging" -PARAM date "%DATE%"
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-ird-4-2.$$$ -PARAM schema "fpml-ird-4-2.xsd" -PARAM area "Interest Rate Derivative" -PARAM date "%DATE%"
:fx
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-fx-4-2.$$$ -PARAM schema "fpml-fx-4-2.xsd" -PARAM area "Foreign Exchange" -PARAM date "%DATE%"
rem goto end
:eqd
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqd-4-2.$$$ -PARAM schema "fpml-eqd-4-2.xsd" -PARAM area "Equity Derivative" -PARAM date "%DATE%"
rem goto end
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eqs-4-2.$$$ -PARAM schema "fpml-eqs-4-2.xsd" -PARAM area "Equity Swap" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-cd-4-2.$$$ -PARAM schema "fpml-cd-4-2.xsd" -PARAM area "Credit Derivative" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-shared-4-2.$$$ -PARAM schema "fpml-shared-4-2.xsd" -PARAM area "Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-enum-4-2.$$$ -PARAM schema "fpml-enum-4-2.xsd" -PARAM area "Enumerations" -PARAM date "%DATE%"
rem new subschemas added in version 4.1
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-eq-shared-4-2.$$$ -PARAM schema "fpml-eq-shared-4-2.xsd" -PARAM area "Equity Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-mktenv-4-2.$$$ -PARAM schema "fpml-mktenv-4-2.xsd" -PARAM area "Market Environment" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-posttrade-4-2.$$$ -PARAM schema "fpml-posttrade-4-2.xsd" -PARAM area "Post-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-pr-4-2.$$$ -PARAM schema "fpml-pr-4-2.xsd" -PARAM area "Pricing and Risk" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-pretrade-4-2.$$$ -PARAM schema "fpml-pretrade-4-2.xsd" -PARAM area "Pre-trade Processes" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-pr-shared-4-2.$$$ -PARAM schema "fpml-pr-shared-4-2.xsd" -PARAM area "Pricing and Risk Shared" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-reporting-4-2.$$$ -PARAM schema "fpml-reporting-4-2.xsd" -PARAM area "Reporting" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-riskdef-4-2.$$$ -PARAM schema "fpml-riskdef-4-2.xsd" -PARAM area "Risk Definitions" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-tradeexec-4-2.$$$ -PARAM schema "fpml-tradeexec-4-2.xsd" -PARAM area "Trade Execution" -PARAM date "%DATE%"
%XALAN% -XML -IN %TEMPDIR%\MERGED.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\fpml-cashflow-matching-4-2.$$$ -PARAM schema "fpml-cashflow-matching-4-2.xsd" -PARAM area "Cashflow Matching" -PARAM date "%DATE%"


:end
@echo off
cd %TEMPDIR%
del fpml-*.xml
rename fpml-main-4-2.$$$  fpml-main-4-2.xml
rename fpml-doc-4-2.$$$  fpml-doc-4-2.xml
rename fpml-asset-4-2.$$$  fpml-asset-4-2.xml
rename fpml-msg-4-2.$$$  fpml-msg-4-2.xml
rename fpml-ird-4-2.$$$  fpml-ird-4-2.xml
rename fpml-fx-4-2.$$$  fpml-fx-4-2.xml
rename fpml-eqd-4-2.$$$  fpml-eqd-4-2.xml
rename fpml-eqs-4-2.$$$  fpml-eqs-4-2.xml
rename fpml-cd-4-2.$$$  fpml-cd-4-2.xml
rename fpml-shared-4-2.$$$  fpml-shared-4-2.xml
rename fpml-enum-4-2.$$$  fpml-enum-4-2.xml
rename fpml-eq-shared-4-2.$$$  fpml-eq-shared-4-2.xml
rename fpml-mktenv-4-2.$$$  fpml-mktenv-4-2.xml
rename fpml-posttrade-4-2.$$$  fpml-posttrade-4-2.xml
rename fpml-pr-4-2.$$$  fpml-pr-4-2.xml
rename fpml-pretrade-4-2.$$$  fpml-pretrade-4-2.xml
rename fpml-pr-shared-4-2.$$$  fpml-pr-shared-4-2.xml
rename fpml-reporting-4-2.$$$  fpml-reporting-4-2.xml
rename fpml-riskdef-4-2.$$$  fpml-riskdef-4-2.xml
rename fpml-tradeexec-4-2.$$$  fpml-tradeexec-4-2.xml

rem ..\tidy -wrap 4096 -quiet -xml < fpml-main-4-2.$$$ > fpml-main-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-ird-4-2.$$$ > fpml-ird-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-fx-4-2.$$$ > fpml-fx-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqd-4-2.$$$ > fpml-eqd-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-eqs-4-2.$$$ > fpml-eqs-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-cd-4-2.$$$ > fpml-cd-4-2.xml
rem ..\tidy -wrap 4096 -quiet -xml < fpml-shared-4-2.$$$ > fpml-shared-4-2.xml


erase *.$$$
cd ..
