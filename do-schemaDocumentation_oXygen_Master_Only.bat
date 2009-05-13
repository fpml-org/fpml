rem Copyright  ISDA, 2007-2009
rem author: Lyteck Lynhiavu
rem date: January 8, 2008
rem description: Generate Schema Documentation from oXygen
echo Generate Schema Documentation from oXygen - START
echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%

REM -linksFile switch expects links.xml file under C:\Program Files\Oxygen XML Editor 8.2\frameworks\xs3p
REM in order to keep all scripts/configuration files together, you need to set a relative path to the location of the batch files directory on your LOCAL PC. Do not include drive C:\
REM for example, if your batch files are located in C:\local\subversion\trunk, then SET BATCH_PATH=../../../../Local/subversion/trunk/
REM SET BATCH_PATH=../../../../Lyteck/FpML/specification/trunk
SET BATCH_PATH=../../../../Irina-Local/Subversion/branches/FpML-5-0
SET OPTIONS= -oxygendir=C:\Program Files\Oxygen XML Editor 8.2
SET OPTIONS=%OPTIONS% -mainOutputDir=%TARGET%
SET OPTIONS=%OPTIONS% -imageFolder=schemaDiagrams
SET OPTIONS=%OPTIONS% -diagramExtension=.png
SET OPTIONS=%OPTIONS% -useHashCodes=false
SET OPTIONS=%OPTIONS% -generateChunks=true
SET OPTIONS=%OPTIONS% -hideComments=true
SET OPTIONS=%OPTIONS% -hideAnnotations=false
SET OPTIONS=%OPTIONS% -searchIncludedSchemas=true
SET OPTIONS=%OPTIONS% -linksFile=%BATCH_PATH%/schemaDocumentation_links_FpML.xml

call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-main.xsd -htmlFileName=fpml-main.xsd.html 
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-allocation.xsd -htmlFileName=fpml-allocation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-asset.xsd -htmlFileName=fpml-asset.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-bond-option.xsd -htmlFileName=fpml-bond-option.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-cd.xsd -htmlFileName=fpml-cd.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-com.xsd -htmlFileName=fpml-com.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-confirmation.xsd -htmlFileName=fpml-confirmation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-contract-notification.xsd -htmlFileName=fpml-contract-notification.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-correlation-swaps.xsd -htmlFileName=fpml-correlation-swaps.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-credit-event-notification.xsd -htmlFileName=fpml-credit-event-notification.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-doc.xsd -htmlFileName=fpml-doc.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-dividend-swaps.xsd -htmlFileName=fpml-dividend-swaps.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-enum.xsd -htmlFileName=fpml-enum.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-eq-shared.xsd -htmlFileName=fpml-eq-shared.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-eqd.xsd -htmlFileName=fpml-eqd.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-fx.xsd -htmlFileName=fpml-fx.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-ird.xsd -htmlFileName=fpml-ird.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-loan.xsd -htmlFileName=fpml-loan.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-matching-status.xsd -htmlFileName=fpml-matching-status.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-mktenv.xsd -htmlFileName=fpml-mktenv.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-msg.xsd -htmlFileName=fpml-msg.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-option-shared.xsd -htmlFileName=fpml-option-shared.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-posttrade.xsd -htmlFileName=fpml-posttrade.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-posttrade-confirmation.xsd -htmlFileName=fpml-posttrade-confirmation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-posttrade-execution.xsd -htmlFileName=fpml-posttrade-execution.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-posttrade-negotiation.xsd -htmlFileName=fpml-posttrade-negotiation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-pretrade.xsd -htmlFileName=fpml-pretrade.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-reconciliation.xsd -htmlFileName=fpml-reconciliation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-reporting.xsd -htmlFileName=fpml-reporting.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-return-swaps.xsd -htmlFileName=fpml-return-swaps.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-riskdef.xsd -htmlFileName=fpml-riskdef.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-shared.xsd -htmlFileName=fpml-shared.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-trade-notification.xsd -htmlFileName=fpml-trade-notification.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-tradeexec.xsd -htmlFileName=fpml-tradeexec.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-valuation.xsd -htmlFileName=fpml-valuation.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-variance-swaps.xsd -htmlFileName=fpml-variance-swaps.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\xmldsig-core-schema.xsd -htmlFileName=xmldsig-core-schema.xsd.html

echo Generate Schema Documentation from oXygen - END