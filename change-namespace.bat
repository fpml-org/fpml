@echo off
rem Author: Marc Gratacos, ISDA. 
rem Created:  Dec., 2004.
rem Copyright 2004-2005
rem
rem Change namespace of FpML examples 
rem
echo Change namespace of FpML examples 
echo =================================
call env

%SAXON% -o %SOURCEDIR%\cd\examples\new\ %SOURCEDIR%\cd\examples\ %SCRIPTDIR%\changeNamespace.xsl pwd="C:\Documents and Settings\MGratacos\My Documents\create_spec\fpml42\fpml42\xml\newExamples"
