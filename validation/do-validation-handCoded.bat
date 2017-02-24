@echo off
ECHO Deleting previously generated validation reports, if any...
del 
del validation_errors
md validation_errors

ECHO Generating the last version of coding-schemes...
call do-scheme-merge.bat
cd validation
ECHO Processing examples in ..\XML
   ECHO Processing bond-options
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/bond-options/ -o validation_errors/bond-options.xml
   ECHO Processing commodity-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/commodity-derivatives/ -o validation_errors/commodity-derivatives.xml
   ECHO Processing correlation-swaps
      java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/correlation-swaps/ -o validation_errors/correlation-swaps.xml
   ECHO Processing credit-derivatives 
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/credit-derivatives/ -o validation_errors/credit-derivatives.xml
   ECHO Processing dividend-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/dividend-swaps/ -o validation_errors/dividend-swaps.xml
   ECHO Processing equity-forwards
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-forwards/ -o validation_errors/equity-forwards.xml
   ECHO Processing equity-options
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-options/ -o validation_errors/equity-options.xml
   ECHO Processing equity-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/equity-swaps/ -o validation_errors/equity-swaps.xml
   ECHO Processing fx-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/fx-derivatives/ -o validation_errors/fx-derivatives.xml
   ECHO Processing inflation-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/inflation-swaps/ -o validation_errors/inflation-swaps.xml
   ECHO Processing interest-rate-derivatives
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/interest-rate-derivatives/ -o validation_errors/interest-rate-derivatives.xml
   ECHO Processing loan
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/loan/ -o validation_errors/loan.xml
   ECHO Processing repo
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/repo/ -o validation_errors/repo.xml
   ECHO Processing securities
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/securities/ -o validation_errors/securities.xml
   rem ECHO Processing total-return-swaps
   rem java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/total-return-swaps/
   ECHO Processing validation/invalid-testcases
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/validation/invalid-testcases/ -o validation_errors/invalid-testcases.xml
   rem ECHO Processing validation/valid-testcases
   rem java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/validation/valid-testcases/
   REM ECHO Processing valuation
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/valuation/
   ECHO Processing variance-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/variance-swaps/ -o validation_errors/variance-swaps.xml
      ECHO Processing volatility-swaps
   java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/products/volatility-swaps/ -o validation_errors/volatility-swaps.xml
   REM ECHO Processing messaging
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/allocations/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/amendments/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/cash-flow-matching/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/confirmations/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/contract-notifications/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/increases/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/novations/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/party-roles/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/portfolio-reconciliation/
   REM java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-10.xml -b 5-10 -w http://www.fpml.org/FpML-5/confirmation -r AllRules -i ../xml/confirmation/messaging/terminations/
