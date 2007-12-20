@echo off
REM Process HandCoded examples in \files\examples
rem java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly files/examples/fpml4-3/credit-derivatives/*.xml
rem java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly files/examples/fpml4-3/equity-options/*.xml

ECHO Deleting previously generated validation reports, if any
del *.xml

ECHO Processing examples in ..\XML
ECHO Processing bond-options
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/bond-options/*.xml
ECHO Processing correlation-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/correlation-swaps/*.xml
ECHO Processing credit-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/credit-derivatives/*.xml
ECHO Processing dividend-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/dividend-swaps/*.xml
ECHO Processing equity-forwards
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/equity-forwards/*.xml
ECHO Processing equity-options
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/equity-options/*.xml
ECHO Processing equity-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/equity-swaps/*.xml
ECHO Processing fx-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/fx-derivatives/*.xml
ECHO Processing inflation-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/inflation-swaps/*.xml
ECHO Processing interest-rate-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/interest-rate-derivatives/*.xml
ECHO Processing total-return-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/total-return-swaps/*.xml
ECHO Processing validation/invalid-testcases
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/validation/invalid-testcases/*.xml
ECHO Processing validation/valid-testcases
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/validation/valid-testcases/*.xml
ECHO Processing valuation
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/valuation/*.xml
ECHO Processing variance-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/variance-swaps/*.xml
ECHO Processing loan
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/loan/*.xml
ECHO Processing messaging
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/allocations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/amendments/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/cash-flow-matching/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/confirmations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/contract-notifications/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/increases/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/novations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/party-roles/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/portfolio-reconciliation/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/messaging/terminations/*.xml
