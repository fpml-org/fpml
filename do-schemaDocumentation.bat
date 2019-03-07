rem Copyright (c) 2002-2015
rem author: Maithili
rem date: July 2015
rem description: Generate Schema Documentation from XMLSpy
echo Generate Schema Documentation from XMLSpy - START
echo =====================================
REM set up environment variables
call env %VIEW%
set VIEW=%1
if "%VIEW%" == "" set VIEW=%REPORTING%
call env %VIEW%

set TARGET=%HTMLDIR%\%VIEW%\%SCHEMAREF%
set XMLVIEWDIR=%XMLDIR%\%VIEW%


:: This is the Java CLASSPATH
SET CP=%XMLSPY%\%JAVAAPI%\%XMLSPYAPIJAR%;%XMLSPY%\%JAVAAPI%\%ALTOVAAUTOMATIONJAR%;%DOCFLEX%\%LIB%\%XMLAPISJAR%;%DOCFLEX%\%LIB%\%XERCESIMPLJAR%;%DOCFLEX%\%LIB%\%RESOLVERJAR%;%DOCFLEX%\%LIB%\%DOCFLEXXMLJAR%

java -Xmx512m -cp "%CP%" %DOCFLEXXMLGENERATORMAINCLASS% -m:IMAGE_PROVIDER_CLASS=%DOCFLEXXMLXMLSPYKITMAINCLASS% -m:XMLSPY_VERSION=%XMLSPYVERSION% -m:XMLSPY_LIBPATH="%XMLSPY%\%JAVAAPI%" -p:integration.XMLSpy.workarounds.api=%XMLSPYWORKAROUNDS% -p:gen.doc.element.local.unifyByType=false -p:gen.doc.element.local.storeByParents=true -template %DOCFLEX%\%TEMPLATESDIR%\%XSDDOCDIR%\%FRAMEDDOCTPLFILE% -format HTML -d %HTMLDIR%\%VIEW%\%SCHEMADOCUMENTATION% -nodialog -launchviewer=false %XMLDIR%\%VIEW%\%FPML%-%MAIN%-%TARGET_VER%%XSDEXTENSION%
