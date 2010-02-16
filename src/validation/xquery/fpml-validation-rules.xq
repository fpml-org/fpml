xquery version "1.0";
(: $Id: fpml-validation-rules.xq 4819 2008-09-18 16:16:29Z matthew $ :)

declare construction preserve;
declare copy-namespaces no-preserve, inherit;

declare default element namespace "http://www.fpml.org/2010/FpML-4-8";
import schema namespace fpml="http://www.fpml.org/2010/FpML-4-8" at "fpml-infoset.xsd"; 
import schema namespace val="http://www.fpml.org/2010/FpML-4-8/validation" at "Validation.xsd";

import module namespace res="http://www.fpml.org/2010/FpML-4-8/results" at "fpml-results.xq";
import module namespace fun="http://www.fpml.org/2010/FpML-4-8/functions" at "fpml-functions.xq";
import module namespace eqd="http://www.fpml.org/2010/FpML-4-8/eqd" at "fpml-eqd.xq";
import module namespace cd="http://www.fpml.org/2010/FpML-4-8/cd" at "fpml-cd.xq";
import module namespace shd="http://www.fpml.org/2010/FpML-4-8/shared" at "fpml-shared.xq";
import module namespace repo="http://www.fpml.org/2010/FpML-4-8/repo" at "fpml-repo.xq";
import module namespace ref="http://www.fpml.org/2010/FpML-4-8/ref" at "fpml-ref.xq";
import module namespace pr="http://www.fpml.org/2010/FpML-4-8/pr" at "fpml-pr.xq";
import module namespace loan="http://www.fpml.org/2010/FpML-4-8/loan" at "fpml-loan.xq";
import module namespace fx="http://www.fpml.org/2010/FpML-4-8/fx" at "fpml-fx.xq";
import module namespace bp="http://www.fpml.org/2010/FpML-4-8/bp" at "fpml-bp.xq";
import module namespace ird="http://www.fpml.org/2010/FpML-4-8/ird" at "fpml-ird.xq";

	validate strict{
		document {
			element val:documentEvaluation {
				$eqd:evaluation/val:documentEvaluation/val:contextEvaluation,
				$shd:evaluation/val:documentEvaluation/val:contextEvaluation,
				$cd:evaluation/val:documentEvaluation/val:contextEvaluation,
				$repo:evaluation/val:documentEvaluation/val:contextEvaluation,
				$ref:evaluation/val:documentEvaluation/val:contextEvaluation,
				$pr:evaluation/val:documentEvaluation/val:contextEvaluation,
				$loan:evaluation/val:documentEvaluation/val:contextEvaluation,
				$fx:evaluation/val:documentEvaluation/val:contextEvaluation,		
				$bp:evaluation/val:documentEvaluation/val:contextEvaluation,
				$ird:evaluation/val:documentEvaluation/val:contextEvaluation					
			}	
		}
	}
