REM do-scheme-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
call env

%SAXON% %SOURCEDIR%\commodities\commodityReferencePrice.xml %SCRIPTDIR%\doc2scheme.xsl pwd="C:\Marc-Local\spec-dev\fpml42\fpml42\commodityScheme"