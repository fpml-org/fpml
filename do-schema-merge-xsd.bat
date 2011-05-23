REM do-schema-merge-xsd.bat
REM Merge subschemas into one master schema
rem copyright ISDA, 2011
echo Do Merge subschemas into one master schema

echo ==================================
REM set up environment variables
call env

Rem  ***************Create merged directory **************************************
md %SCHEMAMERGEDDIR%
cd xml
del *.*~

Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy xmldsig*.xsd ..\%SCHEMAMERGEDDIR%
del xmldsig*.xsd

Rem  ***************Merge fpml files into large file**************************************
java -cp ..\ibmext.jar com.ibm.fpml.Merge *.xsd > ..\%TEMPDIR%\schema-MERGED.$$$
cd ..


@echo on
Rem *****************Remove extras and Convert to xsd ************************************
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\schema-MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-merge.xsl -OUT %SCHEMAMERGEDDIR%\fpml-main-%TARGET_VER%.xsd -PARAM version "%TARGET_VER%"

Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy %SCHEMAMERGEDDIR%\xmldsig*.xsd %XMLDIR%


:end
@echo off
