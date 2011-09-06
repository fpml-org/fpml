rem Copyright  ISDA, 2007-2011
rem author: Lyteck Lynhiavu
rem date: January 8, 2008
rem description: Generate Schema Documentation from oXygen
echo Generate Schema Documentation from oXygen - START
echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%PDFDIR%\%VIEW%
set XMLVIEWDIR=%XMLDIR%\%VIEW%

REM -linksFile switch expects links.xml file under C:\Program Files\Oxygen XML Editor 8.2\frameworks\xs3p
REM in order to keep all scripts/configuration files together, you need to set a relative path to the location of the batch files directory on your LOCAL PC. Do not include drive C:\
REM for example, if your batch files are located in C:\local\subversion\trunk, then SET BATCH_PATH=../../../../Local/subversion/trunk/
REM make sure - generateChunks=false
rem SET BATCH_PATH=../../../../Lyteck/FpML/specification/branches/FpML-5-2
rem SET BATCH_PATH=../../../../DCauthen/Specifications/branches/FpML-5-2
SET BATCH_PATH=../../../../Irina-Local/Subversion/branches/FpML-5-2


SET OPTIONS= -oxygendir=C:\Program Files\Oxygen XML Editor 8.2
SET OPTIONS=%OPTIONS% -mainOutputDir=%TARGET%
SET OPTIONS=%OPTIONS% -imageFolder=schemaDiagrams
SET OPTIONS=%OPTIONS% -diagramExtension=.png
SET OPTIONS=%OPTIONS% -useHashCodes=false
SET OPTIONS=%OPTIONS% -generateChunks=false
SET OPTIONS=%OPTIONS% -hideComments=true
SET OPTIONS=%OPTIONS% -hideAnnotations=false
SET OPTIONS=%OPTIONS% -searchIncludedSchemas=true
SET OPTIONS=%OPTIONS% -linksFile=%BATCH_PATH%/schemaDocumentation_links_FpML.xml

call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-main-%TARGET_VER%.xsd -htmlFileName=fpml-main-%TARGET_VER%.xsd.html 
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-asset-%TARGET_VER%.xsd -htmlFileName=fpml-asset-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-bond-option-%TARGET_VER%.xsd -htmlFileName=fpml-bond-option-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-business-events-%TARGET_VER%.xsd -htmlFileName=fpml-business-events-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-cd-%TARGET_VER%.xsd -htmlFileName=fpml-cd-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-collateral-processes-%TARGET_VER%.xsd -htmlFileName=fpml-collateral-processes-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-com-%TARGET_VER%.xsd -htmlFileName=fpml-com-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-confirmation-processes-%TARGET_VER%.xsd -htmlFileName=fpml-confirmation-processes-%TARGET_VER%.xsd.html
rem call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-transparency-processes-%TARGET_VER%.xsd -htmlFileName=fpml-transparency-processes-%TARGET_VER%.xsd.html
rem call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-recordkeeping-processes-%TARGET_VER%.xsd -htmlFileName=fpml-recordkeeping-processes-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-correlation-swaps-%TARGET_VER%.xsd -htmlFileName=fpml-correlation-swaps-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-credit-event-notification-%TARGET_VER%.xsd -htmlFileName=fpml-credit-event-notification-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-dividend-swaps-%TARGET_VER%.xsd -htmlFileName=fpml-dividend-swaps-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-doc-%TARGET_VER%.xsd -htmlFileName=fpml-doc-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-enum-%TARGET_VER%.xsd -htmlFileName=fpml-enum-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-eq-shared-%TARGET_VER%.xsd -htmlFileName=fpml-eq-shared-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-eqd-%TARGET_VER%.xsd -htmlFileName=fpml-eqd-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-fx-%TARGET_VER%.xsd -htmlFileName=fpml-fx-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-generic-%TARGET_VER%.xsd -htmlFileName=fpml-generic-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-standard-%TARGET_VER%.xsd -htmlFileName=fpml-standard-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-ird-%TARGET_VER%.xsd -htmlFileName=fpml-ird-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-loan-%TARGET_VER%.xsd -htmlFileName=fpml-loan-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-mktenv-%TARGET_VER%.xsd -htmlFileName=fpml-mktenv-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-msg-%TARGET_VER%.xsd -htmlFileName=fpml-msg-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-option-shared-%TARGET_VER%.xsd -htmlFileName=fpml-option-shared-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-pretrade-processes-%TARGET_VER%.xsd -htmlFileName=fpml-pretrade-processes-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-reconciliation-%TARGET_VER%.xsd -htmlFileName=fpml-reconciliation-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-reporting-%TARGET_VER%.xsd -htmlFileName=fpml-reporting-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-return-swaps-%TARGET_VER%.xsd -htmlFileName=fpml-return-swaps-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-riskdef-%TARGET_VER%.xsd -htmlFileName=fpml-riskdef-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-shared-%TARGET_VER%.xsd -htmlFileName=fpml-shared-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-valuation-%TARGET_VER%.xsd -htmlFileName=fpml-valuation-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\fpml-variance-swaps-%TARGET_VER%.xsd -htmlFileName=fpml-variance-swaps-%TARGET_VER%.xsd.html
call schemaDocumentation.bat %OPTIONS% -xsdPath=%XMLVIEWDIR%\xmldsig-core-schema.xsd -htmlFileName=xmldsig-core-schema.xsd.html

echo Generate Schema Documentation from oXygen - END
