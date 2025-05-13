rem Copyright (c) 2002-2015
rem author: Maithili
rem date: July 2015
rem description: Generate Schema Documentation
echo Generate Schema Documentation using Flexdoc - START
echo =====================================

set VIEW=%1
call env %VIEW%
if "%VIEW%" == "" set VIEW=%REPORTING%


set TARGET=%HTMLDIR%\%VIEW%\%SCHEMAREF%
set XMLVIEWDIR=%XMLDIR%\%VIEW%

:: This is the Java CLASSPATH
SET CP=%FLEXDOC%\%LIB%\%XMLAPISJAR%;%FLEXDOC%\%LIB%\%XERCESIMPLJAR%;%FLEXDOC%\%LIB%\%RESOLVERJAR%;%FLEXDOC%\%LIB%\%FLEXDOCXMLJAR%


"C:\software\jre1.8.0_311\bin\java" -Xmx512m -cp "%FLEXDOC%\%LIB%\%XMLAPISJAR%;%FLEXDOC%\%LIB%\%XERCESIMPLJAR%;%FLEXDOC%\%LIB%\%RESOLVERJAR%;%FLEXDOC%\%LIB%\%FLEXDOCXMLJAR%" xyz.flexdoc.xml.Generator  -config %FLEXDOC%/config/generator.config %XMLDIR%\%VIEW%\%FPML%-%MAIN%-%TARGET_VER%%XSDEXTENSION% -nodialog=true -d %HTMLDIR%\%VIEW%\%SCHEMADOCUMENTATION%
