FpML 4.3 Working Draft - Readme file
===========================================

The "xml" directory contains the following:

fpml-XXX-4-3.xsd : schema files, as follows:
fpml-main-4-3.xsd - root definitions. 
fpml-doc-4-3.xsd - trade and contract definitions and definitions relating to validation. 
fpml-shared-4-3.xsd - shared definitions used widely throughout the specification. These include items such as base types, shared financial structures, etc. 
fpml-enum-4-3.xsd - shared enumeration definitions. These definitions list the values that enumerated types may take. 
fpml-asset-4-3.xsd - underlyer definitions plus some types used by them (e.g. ones relating to commissions or dividend payouts). 
fpml-msg-4-3.xsd - definitions related to messaging and workflow. 
fpml-ird-4-3.xsd - Interest rate derivative product definitions. 
fpml-fx-4-3.xsd - Foreign exchange product definitions. 
fpml-cd-4-3.xsd - Credit derivative product definitions. 
fpml-eqd-4-3.xsd - Equity Option and Equity Forward Product Definitions. 
fpml-return-swaps-4-3.xsd - Return Swaps Product Definitions. 
fpml-eq-shared-4-3.xsd - Definitions shared by types with Equity Underlyers. 
fpml-valuation-base-4-3.xsd - Definitions used throughout the pricing and risk schema, such as quotations characteristics, measure types, etc. 
fpml-valuation-4-3.xsd - Valuation result sets and related definitions. 
fpml-reporting-4-3.xsd - Messages used for requesting and providing valuation reporting results. 
fpml-mktenv-4-3.xsd - Definitions of market environment data structures such as yield curves, volatility matrices, and the like. 
fpml-riskdef-4-3.xsd - Definitions of valuation and sensitivity results. They include detailed definitions of sensitivity calculations and are intended to be used by sophisticated users. 
fpml-allocation-4-3.xsd - Allocation Components 
fpml-confirmation-4-3.xsd - Confirmation components 
fpml-contract-notification-4-3.xsd - Contract notification components 
fpml-credit-event-notification-4-3.xsd - Credit event notification components 
fpml-matching-status-4-3.xsd - Matching Status Components 
fpml-pretrade-4-3.xsd - Pre-trade messaging components 
fpml-tradeexec-4-3.xsd - Trade execution messaging components 
fpml-trade-notification-4-3.xsd - Trade notification Components 
fpml-posttrade-confirmation-4-3.xsd - Post-trade confirmation messaging components 
fpml-posttrade-execution-4-3.xsd - Post-trade execution messaging components 
fpml-posttrade-negotiation-4-3.xsd - Post-trade negotiation messaging components 
fpml-posttrade-4-3.xsd - Post-trade messaging components 
fpml-cashflow-matching-4-3.xsd - Cash flow matching messaging components 


Plus, the xml directory contains subdirectories for each subset of the 
FpML standard, namely:

credit-derivatives
equity-options
equity-swaps
variance-swaps
fx-derivatives
interest-rate-derivatives
inflation-swaps
msg - messaging; which includes examples for:
 allocations
 amendments
 cash flow matching
 confirmations
 increases
 novations
 party-roles
 terminations
valuation


Each subdirectory contains a number of example files.  These files are named as follows:
YY_exNN_long_description.xml, 
where
YY is the subset identifier and
NN is an integer number.

The examples have a schemaLocation attribute that references their parent 
directory.  In other words, the FpML schema much be present in the parent 
directory of the example file for the example file to validate using the 
schemaLocation attribute.

The schemaLocation attribute previously referenced the examples own directory, 
and extra copies of the schema files were placed in each example directory.
This simplified validation of the examples and helped certain tools to work
properly, but caused some users confusion.

The examples have been validated using Xerces J v 2.4.1.

