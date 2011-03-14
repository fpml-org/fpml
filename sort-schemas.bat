rem copyright ISDA, 2011
REM sort-schemas.bat
REM Sort all content of Schemas
echo Sort Schemas
echo ==================================
REM set up environment variables
call env

set FILE=%SOURCEDIR%\schema\sorted\fpml-shared-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-shared-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-main-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-main-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-asset-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-asset-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-allocation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-allocation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-bond-option-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-bond-option-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-cd-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-cd-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-com-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-com-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-confirmation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-confirmation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-contract-notification-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-contract-notification-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-correlation-swaps-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-correlation-swaps-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-credit-event-notification-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-credit-event-notification-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-dividend-swaps-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-dividend-swaps-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-doc-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-doc-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-enum-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-enum-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-eqd-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-eqd-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-eq-shared-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-eq-shared-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-fx-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-fx-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-ird-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-ird-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-loan-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-loan-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-matching-status-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-matching-status-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-mktenv-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-mktenv-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-msg-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-msg-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-option-shared-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-option-shared-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-posttrade-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-posttrade-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-posttrade-confirmation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-posttrade-confirmation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-posttrade-execution-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-posttrade-execution-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-posttrade-negotiation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-posttrade-negotiation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-pretrade-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-pretrade-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-reconciliation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-reconciliation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-reporting-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-reporting-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-return-swaps-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-return-swaps-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-riskdef-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-riskdef-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-tradeexec-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-tradeexec-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-trade-notification-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-trade-notification-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-valuation-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-valuation-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl

set FILE=%SOURCEDIR%\schema\sorted\fpml-variance-swaps-%TARGET_VER%.xsd
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\schema\fpml-variance-swaps-%TARGET_VER%.xsd %SCRIPTDIR%\sortSchemas.xsl