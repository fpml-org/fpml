rem Copyright (c) 2002-2013
rem author: Maithili
rem date: June 21, 20
rem description: Generate Schema Documentation from XMLSpy
echo Generate Schema Documentation from XMLSpy - START
echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%

SET DOCFLEX=C:\Software\docflex-xml-1.9.0
SET XMLSPY="C:\Program Files\Altova\XMLSpy2019\JavaAPI\XMLSpyAPI.jar";"C:\Program Files\Altova\XMLSpy2019\JavaAPI\AltovaAutomation.jar";"C:\Software\docflex-xml-1.9.0\lib\xml-apis.jar";"C:\Software\docflex-xml-1.9.0\lib\xercesImpl.jar";"C:\Software\docflex-xml-1.9.0\lib\resolver.jar";"C:\Software\docflex-xml-1.9.0\lib\docflex-xml.jar"
java  	-Xmx512m -cp %XMLSPY% com.docflex.xml.Generator -m:IMAGE_PROVIDER_CLASS=com.docflex.xml.xmlspy.SpyKit -m:XMLSPY_VERSION=2019 -m:XMLSPY_LIBPATH="C:\Program Files\Altova\XMLSpy2019\JavaAPI" -p:integration.XMLSpy.workarounds.api=2012 -p:gen.doc.element.local.unifyByType=false -p:gen.doc.element.local.storeByParents=true -template "C:\Software\docflex-xml-1.9.0\templates\XSDDoc\FramedDoc.tpl" -format HTML -d html\%VIEW%\schemaDocumentation -nodialog -launchviewer=false xml\%VIEW%\fpml-main-%TARGET_VER%.xsd