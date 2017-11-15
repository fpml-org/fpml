rem Copyright (c) 2002-2015
rem author: Maithili
rem date: July 2015
rem description: Generate Schema Documentation from XMLSpy
echo Generate Schema Documentation from XMLSpy - START
echo =====================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=reporting
call env %VIEW%

set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%


SET DOCFLEX=C:\Software\docflex-xml-1.9.0
SET XMLSPY=C:\Program Files\Altova\XMLSpy2013

:: This is the Java CLASSPATH
SET CP=%XMLSPY%\JavaAPI\XMLSpyAPI.jar;%XMLSPY%\JavaAPI\AltovaAutomation.jar;%DOCFLEX%\lib\xml-apis.jar;%DOCFLEX%\lib\xercesImpl.jar;%DOCFLEX%\lib\resolver.jar;%DOCFLEX%\lib\docflex-xml.jar

java -Xmx512m -cp "%CP%" com.docflex.xml.Generator -m:IMAGE_PROVIDER_CLASS=com.docflex.xml.xmlspy.SpyKit -m:XMLSPY_VERSION=2013 -m:XMLSPY_LIBPATH="%XMLSPY%\JavaAPI" -p:integration.XMLSpy.workarounds.api=2012 -p:gen.doc.element.local.unifyByType=false -p:gen.doc.element.local.storeByParents=true -template %DOCFLEX%\templates\XSDDoc\FramedDoc.tpl -format HTML -d html\%VIEW%\schemaDocumentation -nodialog -launchviewer=false xml\%VIEW%\fpml-main-%TARGET_VER%.xsd
