@echo off
ECHO Deleting previously generated validation reports, if any...
set VALERRORSDIR=validation_errors_repository
set FILESREPOSITORYDIR=files-repository

del %VALERRORSDIR%
rem md validation_errors
mkdir %VALERRORSDIR%\confirmation\products
mkdir %VALERRORSDIR%\confirmation\business-processes
mkdir %VALERRORSDIR%\legal
mkdir %VALERRORSDIR%\pretrade\products
mkdir %VALERRORSDIR%\recordkeeping
mkdir %VALERRORSDIR%\reporting
mkdir %VALERRORSDIR%\transparency\generated-products


ECHO Processing examples in ..\XML
   ECHO Processing bond-options
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/bond-options/ -o %VALERRORSDIR%/confirmation/products/bond-options.xml
   ECHO Processing commodity-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/commodity-derivatives/ -o %VALERRORSDIR%/confirmation/products/commodity-derivatives.xml
   ECHO Processing correlation-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/correlation-swaps/ -o %VALERRORSDIR%/confirmation/products/correlation-swaps.xml
   ECHO Processing credit-derivatives 
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/credit-derivatives/ -o %VALERRORSDIR%/confirmation/products/credit-derivatives.xml
   ECHO Processing dividend-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/dividend-swaps/ -o %VALERRORSDIR%/confirmation/products/dividend-swaps.xml
   ECHO Processing equity-forwards
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-forwards/ -o %VALERRORSDIR%/confirmation/products/equity-forwards.xml
   ECHO Processing equity-options
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-options/ -o %VALERRORSDIR%/confirmation/products/equity-options.xml
   ECHO Processing equity-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-swaps/ -o %VALERRORSDIR%/confirmation/products/equity-swaps.xml
   ECHO Processing fx-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/fx-derivatives/ -o %VALERRORSDIR%/confirmation/products/fx-derivatives.xml
   ECHO Processing inflation-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/inflation-swaps/ -o %VALERRORSDIR%/confirmation/products/inflation-swaps.xml
   ECHO Processing interest-rate-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/interest-rate-derivatives/ -o %VALERRORSDIR%/confirmation/products/interest-rate-derivatives.xml
   ECHO Processing loan
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/loan/ -o %VALERRORSDIR%/confirmation/products/loan.xml
   ECHO Processing repo
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/repo/ -o %VALERRORSDIR%/confirmation/products/repo.xml
   ECHO Processing securities
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/securities/ -o %VALERRORSDIR%/confirmation/products/securities.xml
   ECHO Processing validation/invalid-testcases
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/validation/invalid-testcases/ -o %VALERRORSDIR%/confirmation/invalid-testcases.xml
   ECHO Processing variance-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/variance-swaps/ -o %VALERRORSDIR%/confirmation/products/variance-swaps.xml
   ECHO Processing volatility-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/volatility-swaps/ -o %VALERRORSDIR%/confirmation/products/volatility-swaps.xml
	ECHO confirmation business processes
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/allocation/ -o %VALERRORSDIR%/confirmation/business-processes/allocation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/clearing/ -o %VALERRORSDIR%/confirmation/business-processes/clearing.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/collateral/ -o %VALERRORSDIR%/confirmation/business-processes/collateral.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/confirmation/ -o %VALERRORSDIR%/confirmation/business-processes/confirmation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/consent/ -o %VALERRORSDIR%/confirmation/business-processes/consent.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/execution-advice/ -o %VALERRORSDIR%/confirmation/business-processes/execution-advice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/execution-notification/ -o %VALERRORSDIR%/confirmation/business-processes/execution-notification.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/option-events/ -o %VALERRORSDIR%/confirmation/business-processes/option-events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/option-exercise-expiry/ -o %VALERRORSDIR%/confirmation/business-processes/option-exercise-expiry.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/packages/ -o %VALERRORSDIR%/confirmation/business-processes/packages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/service-notification/ -o %VALERRORSDIR%/confirmation/business-processes/service-notification.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/trade-change-advice/ -o %VALERRORSDIR%/confirmation/business-processes/trade-change-advice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/trade-info-update/ -o %VALERRORSDIR%/confirmation/business-processes/trade-info-update.xml
	echo legal
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/legal -r AllRules -i ../xml/legal/legal-document/ -o %VALERRORSDIR%/legal/legal-document.xml
	echo pretrade
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/clearing/ -o %VALERRORSDIR%/pretrade/clearing.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/limit-check/ -o %VALERRORSDIR%/pretrade/limit-check.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/product-definitions/ -o %VALERRORSDIR%/pretrade/product-definitions.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/products/credit-derivatives/ -o %VALERRORSDIR%/pretrade/products/credit-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/products/interest-rate-derivatives/ -o %VALERRORSDIR%/pretrade/products/interest-rate-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/reg-reporting/ -o %VALERRORSDIR%/pretrade/reg-reporting.xml
	echo recordkeeping
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/events/ -o %VALERRORSDIR%/recordkeeping/events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/new-events/ -o %VALERRORSDIR%/recordkeeping/new-events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/packages/ -o %VALERRORSDIR%/recordkeeping/packages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/products/ -o %VALERRORSDIR%/recordkeeping/products.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/use-cases/ -o %VALERRORSDIR%/recordkeeping/use-cases.xml
	echo reporting
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/cash-flow-matching/ -o %VALERRORSDIR%/reporting/cash-flow-matching.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/collateral/ -o %VALERRORSDIR%/reporting/collateral.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/credit-event-notice/ -o %VALERRORSDIR%/reporting/credit-event-notice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/entity-reporting/ -o %VALERRORSDIR%/reporting/entity-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/exposure/ -o %VALERRORSDIR%/reporting/exposure.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/portfolio-reconciliation/ -o %VALERRORSDIR%/reporting/portfolio-reconciliation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/position-and-activity-reporting/ -o %VALERRORSDIR%/reporting/position-and-activity-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/recordkeeping/ -o %VALERRORSDIR%/reporting/recordkeeping.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/reset-reporting/ -o %VALERRORSDIR%/reporting/reset-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/securities/ -o %VALERRORSDIR%/reporting/securities.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/validation/invalid-testcases/ -o %VALERRORSDIR%/reporting/invalid-testcases.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/valuation/ -o %VALERRORSDIR%/reporting/valuation.xml
	echo transparency
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/bond-options/ -o %VALERRORSDIR%/transparency/generated-products/bond-options.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/commodity-derivatives/ -o %VALERRORSDIR%/transparency/generated-products/commodity-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/correlation-swaps/ -o %VALERRORSDIR%/transparency/generated-products/correlation-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/credit-derivatives/ -o %VALERRORSDIR%/transparency/generated-products/credit-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/dividend-swaps/ -o %VALERRORSDIR%/transparency/generated-products/dividend-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-forwards/ -o %VALERRORSDIR%/transparency/generated-products/equity-forwards.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-options/ -o %VALERRORSDIR%/transparency/generated-products/equity-options.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-swaps/ -o %VALERRORSDIR%/transparency/generated-products/equity-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/fx-derivatives/ -o %VALERRORSDIR%/transparency/generated-products/fx-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/inflation-swaps/ -o %VALERRORSDIR%/transparency/generated-products/inflation-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/interest-rate-derivatives/ -o %VALERRORSDIR%/transparency/generated-products/interest-rate-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/repo/ -o %VALERRORSDIR%/transparency/generated-products/repo.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/securities/ -o %VALERRORSDIR%/transparency/generated-products/securities.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/variance-swaps/ -o %VALERRORSDIR%/transparency/generated-products/variance-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/volatility-swaps/ -o %VALERRORSDIR%/transparency/generated-products/volatility-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/messages/ -o %VALERRORSDIR%/transparency/messages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/package/ -o %VALERRORSDIR%/transparency/package.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/products/ -o %VALERRORSDIR%/transparency/products.xml
	

	