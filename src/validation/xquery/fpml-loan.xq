xquery version "1.0" encoding "UTF-8";

module namespace loan="http://www.fpml.org/2007/FpML-4-4/loan";

declare default element namespace "http://www.fpml.org/2007/FpML-4-4";
import schema namespace fpml="http://www.fpml.org/2007/FpML-4-4" at "../../schema/fpml-main.xsd"; 
import schema namespace val="http://www.fpml.org/2007/FpML-4-4/validation" at "Validation.xsd";

import module namespace res="http://www.fpml.org/2007/FpML-4-4/results" at "fpml-results.xq";
import module namespace fun="http://www.fpml.org/2007/FpML-4-4/functions" at "fpml-functions.xq";

declare function loan:multipleLenderLoanContractPeriod($interestAccrualSchedule as element(*, InterestAccrualSchedule)) as xs:boolean
(: More than one lenderLoanContractPeriod exists for the InterestAccrualSchedule. :)
{
	count($interestAccrualSchedule/lenderLoanContractPeriod) gt 1
}; 

declare function loan:multipleInterestRatePeriod($interestAccrualSchedule as element(*, InterestAccrualSchedule)) as xs:boolean
(: More than one interestRatePeriod exists for the InterestAccrualSchedule. :)
{
	count($interestAccrualSchedule/interestRatePeriod) gt 1
}; 

declare function loan:multipleInterestAccrualPeriod($interestAccrualSchedule as element(*, InterestAccrualSchedule)) as xs:boolean
(: More than one interestAccrualPeriod exists for the InterestAccrualSchedule. :)
{
	count($interestAccrualSchedule/interestAccrualPeriod) gt 1
}; 

declare variable $loan:evaluation as document-node(element(val:documentEvaluation)) := validate strict{
	document {
		element val:documentEvaluation {
		
for $loanContract in //element(*, LoanContract)
return res:pretty-result(xs:NMTOKEN("ln-1"), $loanContract/currentInterestRatePeriod/startDate ge $loanContract/effectiveDate, $loanContract, ())
,
for $loanContract in //element(*, LoanContract)[currentInterestRatePeriod/floatingRateIndex eq xs:normalizedString("PRIME")]
return res:pretty-result(xs:NMTOKEN("ln-2"), $loanContract/currentInterestRatePeriod/rateFixingDate eq $loanContract/effectiveDate, $loanContract, ())
,
for $interestRatePeriod in //element(*, InterestRatePeriod)
return res:pretty-result(xs:NMTOKEN("ln-3"), ($interestRatePeriod/endDate ge $interestRatePeriod/startDate) and ($interestRatePeriod/startDate ge $interestRatePeriod/rateFixingDate), $interestRatePeriod, ())
,
for $interestRatePeriod in //element(*, InterestRatePeriod)[not(exists(mandatoryCostRate))][exists(interestRate)][exists(margin)][exists(allInRate)]
return res:pretty-result(xs:NMTOKEN("ln-4"), $interestRatePeriod/allInRate eq ($interestRatePeriod/margin + $interestRatePeriod/interestRate), $interestRatePeriod, ())
,
for $interestRatePeriod in //element(*, InterestRatePeriod)[exists(mandatoryCostRate)][exists(interestRate)][exists(margin)][exists(allInRate)]
return res:pretty-result(xs:NMTOKEN("ln-5"), $interestRatePeriod/allInRate eq ($interestRatePeriod/margin + $interestRatePeriod/interestRate + $interestRatePeriod/mandatoryCostRate), $interestRatePeriod, ())
, 
(: ln-6 is broken. See issue: http://www.fpml.org/issues/view.php?id=737
Context: InterestAccrualSchedule (complex type)
ln-6 (Mandatory)
interestRatePeriod/startDate,lenderLoanContractPeriod/startDate, interestAccrualPeriod/startDate must be equal in each period. 
:)
(:
ln-7 (Mandatory)
Preconditions: MultipleInterestRatePeriod
The [n]th interestRatePeriod/endDate must be the previous calendar day of the [n+1]th interestRatePeriod/startDate.
Test cases: [Invalid]
:)
for $interestAccrualSchedule in //element(*, InterestAccrualSchedule)[loan:multipleInterestRatePeriod(.)]
return res:pretty-result(xs:NMTOKEN("ln-7"), every $startDate in $interestAccrualSchedule/interestRatePeriod[position() > 1]/startDate satisfies $startDate - xs:dayTimeDuration("P1D") = $interestAccrualSchedule/interestRatePeriod/endDate, $interestAccrualSchedule, ())
,
for $interestAccrualSchedule in //element(*, InterestAccrualSchedule)[loan:multipleLenderLoanContractPeriod(.)]
return res:pretty-result(xs:NMTOKEN("ln-8"), every $startDate in $interestAccrualSchedule/lenderLoanContractPeriod[position() > 1]/startDate satisfies $startDate - xs:dayTimeDuration("P1D") = $interestAccrualSchedule/lenderLoanContractPeriod/endDate, $interestAccrualSchedule, ("See issue: http://www.fpml.org/issues/view.php?id=743"))
,
for $interestAccrualSchedule in //element(*, InterestAccrualSchedule)[loan:multipleInterestAccrualPeriod(.)]
return res:pretty-result(xs:NMTOKEN("ln-9"), every $startDate in $interestAccrualSchedule/interestAccrualPeriod[position() > 1]/startDate satisfies $startDate - xs:dayTimeDuration("P1D") = $interestAccrualSchedule/interestAccrualPeriod/endDate, $interestAccrualSchedule, ())

		}	
	}
};