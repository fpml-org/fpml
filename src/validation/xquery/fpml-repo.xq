xquery version "1.0" encoding "UTF-8";

module namespace repo="http://www.fpml.org/2007/FpML-4-4/repo";

declare default element namespace "http://www.fpml.org/2007/FpML-4-4";
import schema namespace fpml="http://www.fpml.org/2007/FpML-4-4" at "../../schema/fpml-main.xsd"; 
import schema namespace val="http://www.fpml.org/2007/FpML-4-4/validation" at "Validation.xsd";

import module namespace res="http://www.fpml.org/2007/FpML-4-4/results" at "fpml-results.xq";
import module namespace fun="http://www.fpml.org/2007/FpML-4-4/functions" at "fpml-functions.xq";

declare variable $repo:evaluation as document-node(element(val:documentEvaluation)) := validate strict{
	document {
		element val:documentEvaluation {
		}	
	}
};