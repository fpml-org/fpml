@echo off
rem Author: Marc Gratacos, ISDA. 
rem Created:  Dec., 2004.
rem Updated: Aug 2007 Lyteck Lynhiavu
rem Copyright 2004-2005
rem
rem Change version + namespace of FpML examples 
rem
rem Prerequisite: This assumes each example folder already contains a \new subfolder where the updated examples will be generated
rem version + namespaces are currently hardcoded in changeNamespace.xsl
rem
echo Change namespace of FpML examples 
echo =================================
call env

rem %SAXON% -o %SOURCEDIR%\cd\examples\new\ %SOURCEDIR%\cd\examples\ %SCRIPTDIR%\changeNamespace.xsl pwd="C:\Documents and Settings\MGratacos\My Documents\create_spec\fpml42\fpml42\xml\newExamples"

rem test: java -jar extern\saxon.jar -t -o src\credit-derivatives\examples\fixed src\credit-derivatives\examples\ scripts\changeNamespace.xsl

%SAXON% -o %SOURCEDIR%\credit-derivatives\examples\new %SOURCEDIR%\credit-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\bond-options\examples\new %SOURCEDIR%\bond-options\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\commodity-derivatives\todo_examples\new %SOURCEDIR%\commodity-derivatives\todo_examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\correlation-swaps\examples\new %SOURCEDIR%\correlation-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\credit-derivatives\examples\new %SOURCEDIR%\credit-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\dividend-swaps\examples\new %SOURCEDIR%\dividend-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\equity-forwards\examples\new %SOURCEDIR%\equity-forwards\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\equity-options\examples\new %SOURCEDIR%\equity-options\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\ equity-swaps\examples\new %SOURCEDIR%\ equity-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\fx-derivatives\examples\new %SOURCEDIR%\fx-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\inflation-swaps\examples\new %SOURCEDIR%\inflation-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\interest-rate-derivatives\examples\new %SOURCEDIR%\interest-rate-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\new %SOURCEDIR%\messaging\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\repo\todo_examples\new %SOURCEDIR%\repo\todo_examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\total-return-swaps\examples\new %SOURCEDIR%\total-return-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\validation\examples\invalid-testcases\new %SOURCEDIR%\validation\examples\invalid-testcases\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\validation\examples\valid-testcases\new %SOURCEDIR%\validation\examples\valid-testcases\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\valuation\examples\new %SOURCEDIR%\valuation\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\variance-swaps\examples\new %SOURCEDIR%\variance-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl