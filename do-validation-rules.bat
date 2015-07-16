@echo off
rem Copyright (c) 2002-2015
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
rem Creates the individual validation rule HTML files and directory

if "%VIEW%" == "master" goto run
if "%VIEW%" == "confirmation" goto run
if "%VIEW%" == "reporting" goto run
if "%VIEW%" == "recordkeeping" goto run
if "%VIEW%" == "transparency" goto run
if "%VIEW%" == "pretrade" goto run
goto end

:run
set TARGDIR=html\%VIEW%\validation-rules
if not exist %TARGDIR% md %TARGDIR%

echo Copy rules.css
copy src\validation\rules.css %TARGDIR%

echo Gen HTML for shared components
java -jar extern\saxon.jar -o %TARGDIR%\rules-functions.html src\validation\rules-functions.xml src\validation\XSL\rule_functions.xsl view="%VIEW%"

if "%VIEW%" == "reporting" goto rpt
if "%VIEW%" == "recordkeeping" goto recordkeeping
if "%VIEW%" == "transparency" goto transparency
if "%VIEW%" == "pretrade" goto transparency

echo Gen HTML for confirmation components

java -jar extern\saxon.jar -o %TARGDIR%\rules-english-cd.html src\validation\rules-english-cd.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-eqd.html src\validation\rules-english-eqd.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-fx.html src\validation\rules-english-fx.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ird.html src\validation\rules-english-ird.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-repo.html src\validation\rules-english-repo.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-bp.html src\validation\rules-english-bp.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-loan.html src\validation\rules-english-loan.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem xcopy /i /q /y  src\validation\xquery %TARGDIR%\xquery
goto end

:rpt
echo Gen HTML for reporting components
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-col.html src\validation\rules-english-col.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
java -jar extern\saxon.jar -o %TARGDIR%\rules-english-pr.html src\validation\rules-english-pr.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
 java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"

:recordkeeping
echo Gen HTML for recordkeeping components
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"

:transparency
echo Gen HTML for transparency components
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"

:pretrade
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"
rem java -jar extern\saxon.jar -o %TARGDIR%\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl view="%VIEW%"

:end
