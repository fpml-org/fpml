@echo off
ECHO Deleting previously generated validation reports, if any...
del validation_errors
rem md validation_errors
mkdir validation_errors\confirmation\products
mkdir validation_errors\confirmation\business-processes
mkdir validation_errors\legal
mkdir validation_errors\pretrade\products
mkdir validation_errors\recordkeeping
mkdir validation_errors\reporting
mkdir validation_errors\transparency\generated-products

ECHO Generating the last version of coding-schemes...
call do-scheme-merge.bat
cd validation
ECHO Processing examples in ..\XML
   ECHO Processing bond-options
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/bond-options/ -o validation_errors/confirmation/products/bond-options.xml
   ECHO Processing commodity-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/commodity-derivatives/ -o validation_errors/confirmation/products/commodity-derivatives.xml
   ECHO Processing correlation-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/correlation-swaps/ -o validation_errors/confirmation/products/correlation-swaps.xml
   ECHO Processing credit-derivatives 
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/credit-derivatives/ -o validation_errors/confirmation/products/credit-derivatives.xml
   ECHO Processing dividend-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/dividend-swaps/ -o validation_errors/confirmation/products/dividend-swaps.xml
   ECHO Processing equity-forwards
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-forwards/ -o validation_errors/confirmation/products/equity-forwards.xml
   ECHO Processing equity-options
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-options/ -o validation_errors/confirmation/products/equity-options.xml
   ECHO Processing equity-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-swaps/ -o validation_errors/confirmation/products/equity-swaps.xml
   ECHO Processing fx-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/fx-derivatives/ -o validation_errors/confirmation/products/fx-derivatives.xml
   ECHO Processing inflation-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/inflation-swaps/ -o validation_errors/confirmation/products/inflation-swaps.xml
   ECHO Processing interest-rate-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/interest-rate-derivatives/ -o validation_errors/confirmation/products/interest-rate-derivatives.xml
   ECHO Processing loan
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/loan/ -o validation_errors/confirmation/products/loan.xml
   ECHO Processing repo
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/repo/ -o validation_errors/confirmation/products/repo.xml
   ECHO Processing securities
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/securities/ -o validation_errors/confirmation/products/securities.xml
   ECHO Processing validation/invalid-testcases
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/validation/invalid-testcases/ -o validation_errors/confirmation/invalid-testcases.xml
   ECHO Processing variance-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/variance-swaps/ -o validation_errors/confirmation/products/variance-swaps.xml
   ECHO Processing volatility-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/volatility-swaps/ -o validation_errors/confirmation/products/volatility-swaps.xml
	ECHO confirmation business processes
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/allocation/ -o validation_errors/confirmation/business-processes/allocation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/clearing/ -o validation_errors/confirmation/business-processes/clearing.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/collateral/ -o validation_errors/confirmation/business-processes/collateral.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/confirmation/ -o validation_errors/confirmation/business-processes/confirmation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/consent/ -o validation_errors/confirmation/business-processes/consent.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/execution-advice/ -o validation_errors/confirmation/business-processes/execution-advice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/execution-notification/ -o validation_errors/confirmation/business-processes/execution-notification.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/option-events/ -o validation_errors/confirmation/business-processes/option-events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/option-exercise-expiry/ -o validation_errors/confirmation/business-processes/option-exercise-expiry.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/packages/ -o validation_errors/confirmation/business-processes/packages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/service-notification/ -o validation_errors/confirmation/business-processes/service-notification.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/trade-change-advice/ -o validation_errors/confirmation/business-processes/trade-change-advice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/business-processes/trade-info-update/ -o validation_errors/confirmation/business-processes/trade-info-update.xml
	echo legal
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/legal -r AllRules -i ../xml/legal/legal-document/ -o validation_errors/legal/legal-document.xml
	echo pretrade
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/clearing/ -o validation_errors/pretrade/clearing.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/limit-check/ -o validation_errors/pretrade/limit-check.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/product-definitions/ -o validation_errors/pretrade/product-definitions.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/products/credit-derivatives/ -o validation_errors/pretrade/products/credit-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/products/interest-rate-derivatives/ -o validation_errors/pretrade/products/interest-rate-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/pretrade -r AllRules -i ../xml/pretrade/reg-reporting/ -o validation_errors/pretrade/reg-reporting.xml
	echo recordkeeping
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/events/ -o validation_errors/recordkeeping/events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/new-events/ -o validation_errors/recordkeeping/new-events.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/packages/ -o validation_errors/recordkeeping/packages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/products/ -o validation_errors/recordkeeping/products.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -r AllRules -i ../xml/recordkeeping/use-cases/ -o validation_errors/recordkeeping/use-cases.xml
	echo reporting
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/cash-flow-matching/ -o validation_errors/reporting/cash-flow-matching.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/collateral/ -o validation_errors/reporting/collateral.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/credit-event-notice/ -o validation_errors/reporting/credit-event-notice.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/entity-reporting/ -o validation_errors/reporting/entity-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/exposure/ -o validation_errors/reporting/exposure.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/portfolio-reconciliation/ -o validation_errors/reporting/portfolio-reconciliation.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/position-and-activity-reporting/ -o validation_errors/reporting/position-and-activity-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/recordkeeping/ -o validation_errors/reporting/recordkeeping.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/reset-reporting/ -o validation_errors/reporting/reset-reporting.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/securities/ -o validation_errors/reporting/securities.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/validation/invalid-testcases/ -o validation_errors/reporting/invalid-testcases.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/reporting -r AllRules -i ../xml/reporting/valuation/ -o validation_errors/reporting/valuation.xml
	echo transparency
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/bond-options/ -o validation_errors/transparency/generated-products/bond-options.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/commodity-derivatives/ -o validation_errors/transparency/generated-products/commodity-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/correlation-swaps/ -o validation_errors/transparency/generated-products/correlation-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/credit-derivatives/ -o validation_errors/transparency/generated-products/credit-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/dividend-swaps/ -o validation_errors/transparency/generated-products/dividend-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-forwards/ -o validation_errors/transparency/generated-products/equity-forwards.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-options/ -o validation_errors/transparency/generated-products/equity-options.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/equity-swaps/ -o validation_errors/transparency/generated-products/equity-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/fx-derivatives/ -o validation_errors/transparency/generated-products/fx-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/inflation-swaps/ -o validation_errors/transparency/generated-products/inflation-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/interest-rate-derivatives/ -o validation_errors/transparency/generated-products/interest-rate-derivatives.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/repo/ -o validation_errors/transparency/generated-products/repo.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/securities/ -o validation_errors/transparency/generated-products/securities.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/variance-swaps/ -o validation_errors/transparency/generated-products/variance-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/generated-products/volatility-swaps/ -o validation_errors/transparency/generated-products/volatility-swaps.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/messages/ -o validation_errors/transparency/messages.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/package/ -o validation_errors/transparency/package.xml
	java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/transparency -r AllRules -i ../xml/transparency/products/ -o validation_errors/transparency/products.xml
	

	