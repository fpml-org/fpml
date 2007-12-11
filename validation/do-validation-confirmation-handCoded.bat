@echo off
REM Process HandCoded examples in \files\examples
rem java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly files/examples/fpml4-3/credit-derivatives/*.xml
rem java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly files/examples/fpml4-3/equity-options/*.xml

ECHO Deleting previously generated validation reports, if any
del *.xml

set view=confirmation

ECHO Processing examples in ..\XML
REM ECHO Processing bond-options
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/bond-options/*.xml
REM ECHO Processing correlation-swaps
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/correlation-swaps/*.xml
ECHO Processing credit-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/credit-derivatives/*.xml
REM ECHO Processing dividend-swaps
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/dividend-swaps/*.xml
ECHO Processing equity-forwards
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/equity-forwards/*.xml
ECHO Processing equity-options
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/equity-options/*.xml
ECHO Processing equity-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/equity-swaps/*.xml
ECHO Processing fx-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/fx-derivatives/*.xml
ECHO Processing inflation-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/inflation-swaps/*.xml
ECHO Processing interest-rate-derivatives
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/interest-rate-derivatives/*.xml
ECHO Processing total-return-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/total-return-swaps/*.xml
REM ECHO Processing validation/invalid-testcases
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/validation/invalid-testcases/*.xml
REM ECHO Processing validation/valid-testcases
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/validation/valid-testcases/*.xml
REM ECHO Processing valuation
REM java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/valuation/*.xml
ECHO Processing variance-swaps
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/variance-swaps/*.xml
ECHO Processing messaging
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/allocations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/amendments/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/cash-flow-matching/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/confirmations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/contract-notifications/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/increases/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/novations/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/party-roles/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/portfolio-reconciliation/*.xml
java -cp lib\handcoded.jar;lib\xml-apis.jar;lib\xercesimpl.jar demo.com.handcoded.fpml.ValidateXMLFormattedOutput -schemaOnly ../xml/%view%/messaging/terminations/*.xml
