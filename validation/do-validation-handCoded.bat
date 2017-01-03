@echo off
ECHO Deleting previously generated validation reports, if any...
del *.xml
del validation_errors
md validation_errors
ECHO Processing examples in ..\XML
   ECHO Processing bond-options
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/bond-options/*.xml > validation_errors/bond-options.xml
   ECHO Processing commodity-derivatives
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/commodity-derivatives/*.xml > validation_errors/commodity-derivatives.xml
   ECHO Processing correlation-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/invalid-testcases/*.xml > validation_errors/invalid-testcases.xml
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/invalid-testcases/*.xml > invalid-testcases.xml
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/correlation-swaps/*.xml > correlation-swaps.xml
   ECHO Processing credit-derivatives 
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/credit-derivatives/*.xml > validation_errors/credit-derivatives.xml
   ECHO Processing dividend-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/dividend-swaps/*.xml > validation_errors/dividend-swaps.xml
   ECHO Processing equity-forwards
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/equity-forwards/*.xml > validation_errors/equity-forwards.xml
   ECHO Processing equity-options
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/equity-options/*.xml > validation_errors/equity-options.xml
   ECHO Processing equity-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/equity-swaps/*.xml > validation_errors/equity-swaps.xml
   ECHO Processing fx-derivatives
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/fx-derivatives/*.xml > validation_errors/fx-derivatives.xml
   ECHO Processing inflation-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/inflation-swaps/*.xml > validation_errors/inflation-swaps.xml
   ECHO Processing interest-rate-derivatives
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/interest-rate-derivatives/*.xml > validation_errors/interest-rate-derivatives.xml
   ECHO Processing loan
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/loan/*.xml > validation_errors/loan.xml
   ECHO Processing repo
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/repo/*.xml > repo.xml
   ECHO Processing securities
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/securities/*.xml > repo.xml
   rem ECHO Processing total-return-swaps
   rem java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/total-return-swaps/*.xml
   ECHO Processing validation/invalid-testcases
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/invalid-testcases/*.xml > validation_errors/invalid-testcases.xml
   ECHO Processing validation/invalid-testcases
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/invalid-testcases/*.xml > invalid-testcases.xml
   rem ECHO Processing validation/valid-testcases
   rem java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/valid-testcases/*.xml
   REM ECHO Processing valuation
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/valuation/*.xml
   ECHO Processing variance-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/variance-swaps/*.xml > validation_errors/variance-swaps.xml
      ECHO Processing volatility-swaps
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/products/volatility-swaps/*.xml > volatility-swaps.xml
   
      ECHO Processing invalid-testcases
   java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/validation/invalid-testcases/*.xml > invalid-testcases.xml
   REM ECHO Processing messaging
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/allocations/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/amendments/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/cash-flow-matching/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/confirmations/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/contract-notifications/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/increases/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/novations/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/party-roles/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/portfolio-reconciliation/*.xml
   REM java -cp handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.Validate -catalog files-fpml/catalog-fpml-5-9.xml -schemaOnly ../xml/confirmation/messaging/terminations/*.xml
