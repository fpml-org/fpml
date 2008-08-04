xquery version "1.0" encoding "UTF-8";
(: $Id: fpml-invariants-4-4-3.xq 154 2008-04-30 15:50:19Z u424971 $ :)

module namespace res="http://www.fpml.org/2007/FpML-4-4/results";

declare copy-namespaces no-preserve, inherit;
declare construction strip;

declare default element namespace "http://www.fpml.org/2007/FpML-4-4"; 

import schema namespace val="http://www.fpml.org/2007/FpML-4-4/validation" at "Validation.xsd";

declare function res:pretty-result($constraintName as xs:NMTOKEN, $satisfied as xs:boolean, $evaluationContext as element(), $caveat as xs:string?) as document-node(element(val:contextEvaluation))
(: Pretty prints in XML the results of a rule evaluation. The context is only shown when the constraint is not satisfied :)
{
	validate strict {
		document {
			element val:contextEvaluation { 
				element val:constraint{$constraintName},
				element val:satisfied{$satisfied},
				element val:caveat{$caveat}[exists($caveat)],
				element val:context {$evaluationContext}[not($satisfied)] 
			}
		}
	}
};