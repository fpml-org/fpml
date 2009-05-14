REM do-schema-merge-xsd.bat
REM Merge subschemas into one master schema
rem Copyright 2009
echo Do Merge subschemas into one master schema

echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env

set XMLVIEWDIR=%XMLDIR%\%VIEW%

Rem  ***************Create merged directory **************************************
md %SCHEMAMERGEDDIR%
md %SCHEMAMERGEDDIR%\%VIEW%
cd %XMLVIEWDIR%
del *.*~

Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy xmldsig*.xsd ..\..\%SCHEMAMERGEDDIR%\%VIEW%
del xmldsig*.xsd
copy example*.xsd ..\..\%SCHEMAMERGEDDIR%\%VIEW%
del example*.xsd 

Rem  ***************Merge fpml files into large file**************************************
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge *.xsd > ..\..\%TEMPDIR%\schema-MERGED.$$$
cd ..
cd ..

@echo on
Rem *****************Remove extras and Convert to xsd ************************************
%XALAN% org.apache.xalan.xslt.Process -XML -PARAM view %VIEW% -IN %TEMPDIR%\schema-MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-merge.xsl -OUT %SCHEMAMERGEDDIR%\%VIEW%\fpml-main-%TARGET_VER%.xsd


Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy %SCHEMAMERGEDDIR%\%VIEW%\xmldsig*.xsd %XMLVIEWDIR%
copy %SCHEMAMERGEDDIR%\%VIEW%\example*.xsd %XMLVIEWDIR%


:end
@echo off
