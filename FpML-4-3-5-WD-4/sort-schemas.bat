REM sort-schemas.bat
REM Sort all content of Schemas
echo Sort Schemas
echo ==================================
REM set up environment variables
call env

set FILE=%SOURCEDIR%\schema\sorted\fpml-shared-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-shared-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-main-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-main-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-cd-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-cd-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-doc-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-doc-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-enum-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-enum-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-eqd-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-eqd-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-eqs-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-eqs-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-eq-shared-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-eq-shared-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-fx-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-fx-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-ird-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-ird-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-asset-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-asset-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-mktenv-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-mktenv-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-msg-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-msg-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-posttrade-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-posttrade-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-pr-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-pr-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-pretrade-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-pretrade-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-pr-shared-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-pr-shared-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-reporting-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-reporting-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-riskdef-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-riskdef-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-tradeexec-4-2.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-tradeexec-4-2.xsd %SCRIPTDIR%\sortSchemas.xsl
