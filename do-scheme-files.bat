rem copyright ISDA, 2010
REM do-scheme-xml.bat
REM Generate the XML files for the schemes
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
call env

%SAXON% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="C:\Irina-Local\Subversion\branches\FpML-4-8\codelist"

rem copy files (readme and schema) from codelist source to generated codelist directory

copy src\codelist\*.xsd codelist\
copy src\codelist\*.txt codelist\
