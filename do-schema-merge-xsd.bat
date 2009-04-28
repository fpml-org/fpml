REM do-schema-merge-xsd.bat
REM Merge subschemas into one master schema
rem Copyright 2009
echo Do Merge subschemas into one master schema

echo ==================================
REM set up environment variables
call env

Rem  ***************Merge fpml files into large file**************************************
cd xml
del *.*~
java -cp ..\ibmext.jar com.ibm.fpml.Merge *.xsd > ..\%TEMPDIR%\schema-MERGED.$$$
cd ..
md %SCHEMAMERGEDDIR%

@echo on
Rem *****************Remove extras and Convert to xsd ************************************
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\schema-MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-merge.xsl -OUT %SCHEMAMERGEDDIR%\fpml-schema-MERGED-%TARGET_VER%.xsd
:end
@echo off
