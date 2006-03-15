FpML 4.2 coding Schemes - Readme file
=====================================

A number of data elements defined in FpML are restricted to holding one of a limited set of possible values, e.g. currency, business centers, etc. Such restricted sets of values are frequently referred to as domains.

Domains in FpML that are expected to change over time are coded using a strategy that has been defined by the Architecture Working Group, referred to as 'Coding Schemes'. Each Coding Scheme is associated with a URI. Coding Schemes can be categorized as one of the following:

* An external coding Scheme, which has a well-known URI. In this case the URI is assigned by an external body, and may or may not have its own versioning, date syntax and semantics.
 
* An external coding Scheme, which does not have a well-known URI. In this case FpML assigns a URI as a proxy to refer to the concept of the external Scheme.  URI will not be versioned.

* An FpML-defined coding Scheme. In this case the Scheme is fully under FpML control and the URI will change reflecting newer versions and revisions as the scheme evolves and changes.



The "codelist.zip" file contains the following coding Scheme XML files:

FpML Schemes (reprsented in XML)
================================
 asset-measure-5-0.xml
 broker-confirmation-type-2-0.xml
 business-center-4-0.xml
 cashflow-type-1-0.xml
 cdx-index-annex-source-1-0.xml
 clearance-system-1-0.xml
 compounding-frequency-1-0.xml
 contractual-definitions-3-0.xml
 contractual-supplement-5-0.xml
 coupon-type-1-0.xml
 credit-matrix-transaction-type-1-0.xml
 credit-seniority-1-0.xml
 credit-seniority-trading-1-0.xml
 cut-name-1-0.xml
 day-count-fraction-1-0.xml
 derivative-calculation-method-1-0.xml
 entity-type-1-0.xml
 floating-rate-index-1-0.xml
 governing-law-1-0.xml
 inflation-index-description-1-0.xml
 inflation-index-source-1-0.xml
 inflation-main-publication-1-0.xml
 information-provider-2-0.xml
 interpolation-method-1-0.xml
 market-disruption-1-0.xml
 master-agreement-type-1-0.xml
 master-confirmation-type-4-0.xml
 matrix-type-1-0.xml
 perturbation-type-1-0.xml
 price-quote-units-1-0.xml
 pricing-input-type-1-0.xml
 product-type-simple-1-0.xml
 query-parameter-operator-1-0.xml
 quote-timing-1-0.xml
 restructuring-1-0.xml
 scheduled-date-type-1-0.xml
 set-of-schemes-1-0.xml
 settlement-method-1-0.xml
 settlement-price-source-1-0.xml
 settlement-rate-option-1-0.xml
 spread-schedule-type-1-0.xml
 trade-cashflows-status-1-0.xml


External Schemes (represented in Specification, not in XML)
===========================================================
 countryScheme - provides codes for country
 currencyScheme - provides codes for currency
 entityIdScheme - qualifier for using entity identifiers
 entityNameScheme - specifies entity names used
 floatingRateIndexScheme - allows floating rate index code definitions
 exchangeIdScheme - specifies a set of exchange identifiers
 instrumentIdScheme - specifies a set of instrument identifiers
 partyIdScheme - provides codes for identification of parties



Additional Information
======================
The Coding Schemes follow the content model defined by the CodeList.xsd schema file.

The FpML coding Schemes have been validated using Xerces J v 2.4.1.

For more information about Code Lists and Enumerated Values, visit:
http://www.idealliance.org/proceedings/xml04/abstracts/paper86.html 


