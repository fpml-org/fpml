FpML 5.0 Working Draft - Readme file
===========================================

The "xml" directory contains three directories:
* pretrade - contains the pretrade view of FpML
* reporting - contains the reporting view of FpML
* confirmation - contains the confirmation view of FpML

Within each of these directories, there are schema files and example subdirectories.

The schema files are labelled fpml-XXX-5-0.xsd, as follows:
    * fpml-main-5-0.xsd - Root definitions.
    * fpml-doc-5-0.xsd - Trade and contract definitions and definitions relating to validation.
    * fpml-shared-5-0.xsd - Shared definitions used widely throughout the specification. These include items such as base types, shared financial structures, etc.
    * fpml-enum-5-0.xsd - Shared enumeration definitions. These definitions list the values that enumerated types may take.
    * fpml-asset-5-0.xsd - Underlyer definitions plus some types used by them (e.g. ones relating to commissions or dividend payouts).
    * fpml-msg-5-0.xsd - Definitions related to messaging and workflow.
    * fpml-ird-5-0.xsd - Interest rate derivative product definitions.
    * fpml-fx-5-0.xsd - Foreign exchange product definitions.
    * fpml-cd-5-0.xsd - Credit derivative product definitions.
    * fpml-com-5-0.xsd - Commodity product definitions.
    * fpml-eqd-5-0.xsd - Equity Option and Equity Forward Product Definitions.
    * fpml-return-swaps-5-0.xsd - Return Swaps Product Definitions.
    * fpml-eq-shared-5-0.xsd - Definitions shared by types with Equity Underlyers.
    * fpml-bond-option-5-0.xsd - Bond and Convertible Bond Options Product Definitions.
    * fpml-option-shared-5-0.xsd - Shared option definitions used for defining the common features of options.
    * fpml-valuation-5-0.xsd – Valuation result sets and related definitions.
    * fpml-reporting-5-0.xsd – Messages used for requesting and providing valuation reporting results.
    * fpml-mktenv-5-0.xsd – Definitions of market environment data structures such as yield curves, volatility matrices, and the like.
    * fpml-riskdef-5-0.xsd – Definitions of valuation and sensitivity results. They include detailed definitions of sensitivity calculations and are intended to be used by sophisticated users.
    * fpml-allocation-5-0.xsd - Allocation Components
    * fpml-confirmation-5-0.xsd - Confirmation components
    * fpml-contract-notification-5-0.xsd - Contract notification components
    * fpml-credit-event-notification-5-0.xsd - Credit event notification components
    * fpml-matching-status-5-0.xsd - Matching Status Components
    * fpml-pretrade-5-0.xsd - Pre-trade messaging components
    * fpml-tradeexec-5-0.xsd - Trade execution messaging components
    * fpml-trade-notification-5-0.xsd - Trade notification Components
    * fpml-posttrade-confirmation-5-0.xsd - Post-trade confirmation messaging components
    * fpml-posttrade-execution-5-0.xsd - Post-trade execution messaging components
    * fpml-posttrade-negotiation-5-0.xsd - Post-trade negotiation messaging components
    * fpml-posttrade-5-0.xsd - Post-trade messaging components
    * fpml-reconciliation-5-0.xsd - Cash flow matching and Portfolio Reconciliation messaging components



Plus, the xml directory contains subdirectories for each subset of the 
FpML standard, namely:

commodity-derivatives
credit-derivatives
correlation-swaps
equity-options
equit-forwards
bond-options
equity-swaps
variance-swaps
fx-derivatives
interest-rate-derivatives
inflation-swaps
dividend-swaps
loan
msg - messaging; which includes examples for:
 allocations
 amendments
 cash flow matching
 confirmations
 increases
 novations
 party-roles
 terminations
 portfolio reconciliation
 contract notifications
valuation


Each subdirectory contains a number of example files.  These files are named as follows:
YY_exNN_long_description.xml, 
where
YY is the subset identifier and
NN is an integer number.

The examples have a schemaLocation attribute that references their parent 
directory.  In other words, the FpML schema must be present in the parent 
directory of the example file for the example file to validate using the 
schemaLocation attribute.

The schemaLocation attribute previously referenced the examples' own directory, 
and extra copies of the schema files were placed in each example directory.
This simplified validation of the examples and helped certain tools to work
properly, but caused some users confusion.

The examples have been validated using Xerces J v 2.4.1.