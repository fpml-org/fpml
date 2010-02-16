xquery version "1.0" encoding "UTF-8";
(: $Id: fpml-pr.xq 4763 2008-09-15 10:28:42Z matthew $ :)

module namespace pr="http://www.fpml.org/2010/FpML-4-8/pr";

declare default element namespace "http://www.fpml.org/2010/FpML-4-8";
import schema namespace fpml="http://www.fpml.org/2010/FpML-4-8" at "../../schema/fpml-main.xsd"; 
import schema namespace val="http://www.fpml.org/2010/FpML-4-8/validation" at "Validation.xsd";

import module namespace res="http://www.fpml.org/2010/FpML-4-8/results" at "fpml-results.xq";
import module namespace fun="http://www.fpml.org/2010/FpML-4-8/functions" at "fpml-functions.xq";

declare variable $pr:evaluation as document-node(element(val:documentEvaluation)) := validate strict{
	document {
		element val:documentEvaluation {
		}	
	}
};