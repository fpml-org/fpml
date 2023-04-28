@echo off
rem Copyright (c) 2002-2015
set VIEW=%1

if "%VIEW%" == "" set VIEW=%MASTER%
rem Creates the individual validation rule HTML files and directory

if "%VIEW%" == "%MASTER%" goto run
if "%VIEW%" == "%CONFIRMATION%" goto run
if "%VIEW%" == "%REPORTING%" goto run
if "%VIEW%" == "%RECORDKEEPING%" goto run
if "%VIEW%" == "%TRANSPARENCY%" goto run
if "%VIEW%" == "%PRETRADE%" goto run
if "%VIEW%" == "%LEGAL%" goto run
goto end

:run
set TARGDIR=%HTMLDIR%\%VIEW%\%VALIDATIONRULESDIR%
echo %TARGDIR%
if not exist %TARGDIR% md %TARGDIR%

echo Copy %RULESCSSFILE%
copy %SOURCEDIR%\%VALIDATION%\%RULESCSSFILE% %TARGDIR%

echo Gen HTML for shared components
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESFUNCTIONSHTMLFILE% %SOURCEDIR%\%VALIDATION%\%RULESFUNCTIONXMLFILE% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEFUNCTIONSXSLFILE% view="%VIEW%"
if "%VIEW%" == "%CONFIRMATION%" goto conf
if "%VIEW%" == "%REPORTING%" goto rpt
if "%VIEW%" == "%RECORDKEEPING%%" goto recordkeeping
if "%VIEW%" == "%TRANSPARENCY%" goto transparency
if "%VIEW%" == "%PRETRADE%" goto transparency
goto end
echo Gen HTML for confirmation components
:conf
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%CREDITDERIVATIVESSHORT%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%CREDITDERIVATIVESSHORT%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%EQD%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%EQD%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%FX%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%FX%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%IRD%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%IRD%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%REPO%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%REPO%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%SECLEN%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%SECLEN%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%BP%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%BP%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%SHARED%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%SHARED%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%REF%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%REF%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%LOAN%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%LOAN%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%MSG%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%MSG%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
rem xcopy /i /q /y  src\validation\xquery %TARGDIR%\xquery
goto end
:rpt
echo Gen HTML for reporting components
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%COL%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%COL%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%PR%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%PR%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%REF%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%REF%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
goto end
:recordkeeping
echo Gen HTML for recordkeeping components
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%REPOSFTR%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%REPOSFTR%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
"C:\software\jre1.8.0_311\bin\java" -jar %EXTERNSAXONJAR% -o %TARGDIR%\%RULESENGLISH%-%SECLENSFTR%%HTMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%RULESENGLISH%-%SECLENSFTR%%XMLEXTENSION% %SOURCEDIR%\%VALIDATION%\%XSLDIR%\%RULEGROUPEDXSLFILE% view="%VIEW%"
goto end
:transparency
echo Gen HTML for transparency components
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
goto end
:pretrade
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem "C:\software\jre1.8.0_311\bin\java" -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
goto end
:end
