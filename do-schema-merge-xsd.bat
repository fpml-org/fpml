REM do-schema-merge-xsd.bat
REM Merge subschemas into one master schema
rem Copyright (c) 2002-2015
echo Do Merge subschemas into one master schema

echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%

set SCHEMAMERGEDDIRANNOTATIONS=merged-schema-annotations
set XMLVIEWDIR=%XMLDIR%\%VIEW%

Rem  ***************Create merged directory **************************************
md %SCHEMAMERGEDDIRANNOTATIONS%
md %SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%
md %SCHEMAMERGEDDIR%
md %SCHEMAMERGEDDIR%\%VIEW%
md %TEMPDIR%
cd %XMLVIEWDIR%
del *.*~

Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy xmldsig*.xsd ..\..\%SCHEMAMERGEDDIR%\%VIEW%
copy xmldsig*.xsd ..\..\%SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%
del xmldsig*.xsd
copy example*.xsd ..\..\%SCHEMAMERGEDDIR%\%VIEW%
copy example*.xsd ..\..\%SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%
del example*.xsd 

Rem  ***************Merge fpml files into large file**************************************
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge *.xsd > ..\..\%TEMPDIR%\schema-MERGED.$$$
cd ..
cd ..

@echo on
Rem *****************Remove extras and Convert to xsd ************************************
%XALAN% -XML -PARAM view %VIEW% -IN %TEMPDIR%\schema-MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-merge.xsl -OUT %SCHEMAMERGEDDIR%\%VIEW%\fpml-main-%TARGET_VER%.xsd

Rem *****************Create merged-schema with annotations and Convert to xsd ************************************
%XALAN% -XML -PARAM view %VIEW% -IN %TEMPDIR%\schema-MERGED.$$$ -XSL %SCRIPTDIR%\gen-schema-merge-annotations.xsl -OUT %SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%\fpml-main-%TARGET_VER%.xsd


Rem  ***************Remove XML Digital Signature Schema before merging other XSDs  **************************************
copy %SCHEMAMERGEDDIR%\%VIEW%\xmldsig*.xsd %XMLVIEWDIR%
copy %SCHEMAMERGEDDIR%\%VIEW%\example*.xsd %XMLVIEWDIR%


Rem  ***************Remove XML Digital Signature Schema before merging other XSDs to merged-schema with annotations **************************************
copy %SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%\xmldsig*.xsd %XMLVIEWDIR%
copy %SCHEMAMERGEDDIRANNOTATIONS%\%VIEW%\example*.xsd %XMLVIEWDIR%


:end
del %TEMPDIR%
@echo off
