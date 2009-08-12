xquery version "1.0" encoding "UTF-8";
(: $Id: fpml-repo.xq 4763 2008-09-15 10:28:42Z matthew $ :)

module namespace repo="http://www.fpml.org/2009/FpML-4-7/repo";

declare default element namespace "http://www.fpml.org/2009/FpML-4-7";
import schema namespace fpml="http://www.fpml.org/2009/FpML-4-7" at "../../schema/fpml-main.xsd"; 
import schema namespace val="http://www.fpml.org/2009/FpML-4-7/validation" at "Validation.xsd";

import module namespace res="http://www.fpml.org/2009/FpML-4-7/results" at "fpml-results.xq";
import module namespace fun="http://www.fpml.org/2009/FpML-4-7/functions" at "fpml-functions.xq";

declare variable $repo:evaluation as document-node(element(val:documentEvaluation)) := validate strict{
	document {
		element val:documentEvaluation {
		}	
	}
};