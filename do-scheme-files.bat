REM do-scheme-xml.bat
REM Generate the XML files for the schemes
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
call env


%SAXON% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="C:\Documents and Settings\MGratacos\My Documents\create_spec\fpml42\fpml42\xml\schemes"
