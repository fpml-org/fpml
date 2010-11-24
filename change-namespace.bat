@echo off
rem Author: Lyteck Lynhiavu, ISDA. 2007
rem
rem copyright ISDA, 2010
rem Change namespace of FpML examples 
rem
rem Prerequisite: This assumes each example folder already contains a \new subfolder where the updated examples will be generated
rem
echo Change namespace of FpML examples 
echo =================================
call env
rem this works: java -jar extern\saxon.jar -t -o src\credit-derivatives\examples\fixed src\credit-derivatives\examples\ scripts\changeNamespace.xsl

rem the following examples are burried one level deep and require the paths in xsi:schemaLocation to be ../
%SAXON% -o %SOURCEDIR%\bond-options\examples\new %SOURCEDIR%\bond-options\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\commodity-derivatives\examples\new %SOURCEDIR%\commodity-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\correlation-swaps\examples\new %SOURCEDIR%\correlation-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\credit-derivatives\examples\new %SOURCEDIR%\credit-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\dividend-swaps\examples\new %SOURCEDIR%\dividend-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\equity-forwards\examples\new %SOURCEDIR%\equity-forwards\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\equity-options\examples\new %SOURCEDIR%\equity-options\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\equity-swaps\examples\new %SOURCEDIR%\equity-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\fx-derivatives\examples\new %SOURCEDIR%\fx-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\inflation-swaps\examples\new %SOURCEDIR%\inflation-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\interest-rate-derivatives\examples\new %SOURCEDIR%\interest-rate-derivatives\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\repo\todo_examples\new %SOURCEDIR%\repo\todo_examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\total-return-swaps\examples\new %SOURCEDIR%\total-return-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\valuation\examples\new %SOURCEDIR%\valuation\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\variance-swaps\examples\new %SOURCEDIR%\variance-swaps\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\new %SOURCEDIR%\messaging\examples\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\loan\examples\new %SOURCEDIR%\loan\examples\ %SCRIPTDIR%\changeNamespace.xsl

rem the following examples are burried an extra level deep (2-level) and require the paths in xsi:schemaLocation modified from ../ to ../../
%SAXON% -o %SOURCEDIR%\messaging\examples\allocations\new %SOURCEDIR%\messaging\examples\allocations\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\amendments\new %SOURCEDIR%\messaging\examples\amendments\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\cash-flow-matching\new %SOURCEDIR%\messaging\examples\cash-flow-matching\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\confirmations\new %SOURCEDIR%\messaging\examples\confirmations\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\contract-notifications\new %SOURCEDIR%\messaging\examples\contract-notifications\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\increases\new %SOURCEDIR%\messaging\examples\increases\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\novations\new %SOURCEDIR%\messaging\examples\novations\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\party-roles\new %SOURCEDIR%\messaging\examples\party-roles\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\portfolio-reconciliation\new %SOURCEDIR%\messaging\examples\portfolio-reconciliation\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\messaging\examples\terminations\new %SOURCEDIR%\messaging\examples\terminations\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\validation\examples\invalid-testcases\new %SOURCEDIR%\validation\examples\invalid-testcases\ %SCRIPTDIR%\changeNamespace.xsl
%SAXON% -o %SOURCEDIR%\validation\examples\valid-testcases\new %SOURCEDIR%\validation\examples\valid-testcases\ %SCRIPTDIR%\changeNamespace.xsl