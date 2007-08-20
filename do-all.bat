@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Modified by Marc Gratacos, ISDA
rem Created:  March., 2003.
rem Last Time Mofidified: March 2004.
rem Copyright 2004, ISDA
rem
rem Generate Documentation for FpML spec 
rem Usage:
rem 	do-all [all|master|<view>]
rem
set GENVIEW=%1
if "%GENVIEW%" == "" set GENVIEW=master

if /i not "%GENVIEW%" == "ALL" goto gen
if exist html del /s /q html\*.*
if exist html rd /s /q html
md html
if exist pdf del /s /q pdf\*.*
if exist pdf rd /s /q pdf
md pdf
if exist tmp del /s /q tmp\*.*
if exist tmp rd /s /q tmp
md tmp

call do-all master
call do-all pretrade
call do-all reporting
call do-all confirmation

goto end

:gen
echo Generate FpML spec for %GENVIEW%
echo ==============================
echo .
del /s *.*~


rem copy SVG files from Turbo XML directory 
call fetch-svg %GENVIEW%
rem copy examples and schema files
echo  --------------------------------------------------------------------
echo Generating schemas and examples for %GENVIEW%
echo ---------------------
call copyXml %GENVIEW%
rem Generate cross-refs
echo ---------------------
echo Generating cross-refs for %GENVIEW%
echo ---------------------
call do-xref %GENVIEW%
set FILE=%HTMLDIR%\%GENVIEW%\fpml-%TARGET_VER%-index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\%GENVIEW%_xref.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

rem Generate HTML intro sections (copies images, too)
echo  --------------------------------------------------------------------
echo Generating intros for %GENVIEW%
echo ---------------------
copy src\fpml.css html\%GENVIEW%
call do-intro-html.bat %GENVIEW%
rem Generate Menu for Navigation
echo  --------------------------------------------------------------------
call do-left-menu.bat %GENVIEW%
rem Generate HTML intro sections but broken into multiple files
echo  --------------------------------------------------------------------
call do-intro-html-multiple-files.bat %GENVIEW%
rem Generate Menu for Navigation (multiple files) 
echo  --------------------------------------------------------------------
call do-left-menu-multiple-files.bat %GENVIEW%
rem Generate Schema Reference Documentation
echo  --------------------------------------------------------------------
echo Generating schema documentation for %GENVIEW%
call generate-all-schema-doc ALL %GENVIEW%
echo  --------------------------------------------------------------------
echo  --------------------------------------------------------------------
rem Generate individual files for coding Schemes
echo Generating coding scheme documentation for %GENVIEW%
call do-scheme-files.bat %GENVIEW%
echo  --------------------------------------------------------------------
rem Generate individual HTML files for validation rules
echo Generating validation rules documentation for %GENVIEW%
call do-validation-rules.bat %GENVIEW%
echo  --------------------------------------------------------------------


