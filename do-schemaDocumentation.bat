rem Copyright (c) 2002-2012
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



SET DOCFLEX=C:\Software\docflex-xml-1.8.6b2
SET XMLSPY="C:\Program Files\Altova\XMLSpy2011\XMLSpyInterface.jar";%DOCFLEX%\lib\xml-apis.jar;%DOCFLEX%\lib\xercesImpl.jar;%DOCFLEX%\lib\resolver.jar;%DOCFLEX%\lib\docflex-xml.jar  
java  	-Xmx512m -cp %XMLSPY% com.docflex.xml.Generator -m:IMAGE_PROVIDER_CLASS=com.docflex.xml.xmlspy.SpyKit -m:XMLSPY_VERSION=2011 -template %DOCFLEX%\templates\XSDDoc\FramedDoc.tpl -format HTML -d html\%VIEW%\schemaDocumentation -nodialog -launchviewer=false xml\%VIEW%\fpml-main-%TARGET_VER%.xsd

