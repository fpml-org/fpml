REM do-scheme-xml.bat
REM Generate the XML files for the schemes
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
call env


%SAXON% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="C:\Marc-Local\spec-dev\fpml42\fpml42\xml\coding-scheme"
