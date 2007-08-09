@echo off
rem Author:  Marc Gratacos (ISDA)
rem February. 2004
rem copyright ISDA, 2004
rem
echo Copy Javascript Files
echo ================
call env
set TARGET=%HTMLDIR%\

rem copy files from source to images directory

copy src\javascript\*.js %TARGET%
copy src\javascript\*.css %TARGET%
copy src\javascript\*.htm %TARGET%


rem Generate HTML Schemes frame
echo -----------------------
echo Generate HTML Schemes frame
echo -----------------------
    /**
     * TODOC.
     * @param xml TODOC
     */
    protected void writeRecordIdFilter(GdGuiWriter xml) {
        String record_id = (String) queryParams.get(FILTER_INPUT_ID);
        writeFilter(xml, FILTER_INPUT_ID, "text", "Input ID", record_id);
    }
set FILE=%HTMLDIR%\fpml-%TARGET-VER%-schemes-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab4.js"

rem Generate tocTab4 javascript file
echo -------------------------------
echo Generate tocTab4 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab4.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\createTocTabSchemes.xsl targetFile="fpml-%TARGET_VER%-schemes.html"

echo =======================================

rem Generate HTML Intro frame
echo -----------------------
echo Generate HTML Intro frame
echo -----------------------
set FILE=%HTMLDIR%\index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab1_1.js"

rem Generate tocTab1 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab1_1.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createTocTabMultipleFiles.xsl targetFile="fpml-%TARGET_VER%-intro.html"

echo =======================================

rem Generate HTML Examples frame
echo ---------------------------
echo Generate HTML Examples frame
echo ---------------------------
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-examples-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab2.js"


rem Generate tocTab2 javascript file
echo -------------------------------
echo Generate tocTab2 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab2.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\createTocTab.xsl targetFile="fpml-%TARGET_VER%-examples.html"

echo =======================================

rem Generate HTML Index frame
echo -----------------------
echo Generate HTML Index frame
echo -----------------------
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-index-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\xref.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab3.js"

rem Generate tocTab3 javascript file
echo -------------------------------
echo Generate tocTab3 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab3.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\xref.xml %SCRIPTDIR%\createTocTab.xsl targetFile="fpml-%TARGET_VER%-index.html"



:end
