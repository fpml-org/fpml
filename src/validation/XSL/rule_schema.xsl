<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE version [

<!-- version definitions (in XML entities) -->
<!ENTITY % fpml.version.entities SYSTEM "../../fpml-version-entities.ent">
%fpml.version.entities;

]>


<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:xsd="http://www.w3.org/2001/XMLSchema">

	<xsl:param name="view" select="'master'"/>
	<xsl:variable name="pfx" select="concat('../../../xml/',$view)"/>
	<xsl:variable name="notview" select="concat('!', $view)"/>
	<xsl:variable name="sharedSchema" select="document(concat($pfx, '/fpml-shared-&fpml.version.file.number;.xsd'))/xsd:schema"/>
	<xsl:variable name="irdSchema" select="document(concat($pfx, '/fpml-ird-&fpml.version.file.number;.xsd'))/xsd:schema"/>
	<xsl:variable name="eqdSchema" select="document(concat($pfx, '/fpml-eqd-&fpml.version.file.number;.xsd'))/xsd:schema"/>
	<xsl:variable name="eqsSchema" select="document(concat($pfx, '/fpml-return-swaps-&fpml.version.file.number;.xsd'))/xsd:schema"/>
	<xsl:variable name="cdSchema" select="document(concat($pfx, '/fpml-cd-&fpml.version.file.number;.xsd'))/xsd:schema"/>
	<xsl:variable name="fxSchema" select="document(concat($pfx, '/fpml-fx-&fpml.version.file.number;.xsd'))/xsd:schema"/>	
	
	<!--
	<xsl:variable name="sharedSchema" select="document('../../schema/fpml-shared-&fpml.version.file.number;.xsd')/xsd:schema"/>
	<xsl:variable name="irdSchema" select="document('../../schema/fpml-ird-&fpml.version.file.number;.xsd')/xsd:schema"/>
	<xsl:variable name="eqdSchema" select="document('../../schema/fpml-eqd-&fpml.version.file.number;.xsd')/xsd:schema"/>
	<xsl:variable name="eqsSchema" select="document('../../schema/fpml-return-swaps-&fpml.version.file.number;.xsd')/xsd:schema"/>
	<xsl:variable name="cdSchema" select="document('../../schema/fpml-cd-&fpml.version.file.number;.xsd')/xsd:schema"/>
	<xsl:variable name="fxSchema" select="document('../../schema/fpml-fx-&fpml.version.file.number;.xsd')/xsd:schema"/>	
	-->
	
	<!-- List all elements that instantiate a data type, even if they implement a descendant data type -->

	<xsl:template name="listInstances">
		<xsl:param name="dataType"/>
		
		<xsl:variable name="types" select="$sharedSchema/xsd:complexType[@name=$dataType] | $irdSchema/xsd:complexType[@name=$dataType] | $eqdSchema/xsd:complexType[@name=$dataType] | $eqsSchema/xsd:complexType[@name=$dataType] | $cdSchema/xsd:complexType[@name=$dataType] | $fxSchema/xsd:complexType[@name=$dataType]"/>
				
		<!-- Print out a list of elements that implement this type -->
		
		<div style="border:1px solid black;padding:2px;">
			<xsl:for-each select="$types">
				<span class="emph">as <xsl:value-of select="@name"></xsl:value-of><xsl:text>: </xsl:text></span>
    				<xsl:for-each select="$sharedSchema//xsd:element[@type=current()/@name] | $irdSchema//xsd:element[@type=current()/@name] | $eqdSchema//xsd:element[@type=current()/@name]  | $eqsSchema//xsd:element[@type=current()/@name] | $cdSchema//xsd:element[@type=current()/@name] | $fxSchema//xsd:element[@type=current()/@name]">

					<xsl:value-of select="@name"/>
					<xsl:if test="count(ancestor::xsd:element | ancestor::xsd:complexType)!=0">
						<xsl:text> (in </xsl:text>
						<xsl:value-of select="(ancestor::xsd:complexType | ancestor::xsd:element)[1]/@name"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
					<xsl:text> </xsl:text>
				</xsl:for-each>
			</xsl:for-each>
		</div>
		
		
		<xsl:for-each select="$types">
			<xsl:variable name="derivedTypes" select="$sharedSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name] | $irdSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name] | $eqdSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name] | $eqsSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name] | $cdSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name] | $fxSchema//xsd:complexType[xsd:complexContent/xsd:extension/@base=current()/@name]"/>

			<xsl:for-each select="$derivedTypes">
				<xsl:call-template name="listInstances">
					<xsl:with-param name="dataType" select="@name"/>
				</xsl:call-template>
			</xsl:for-each>
		</xsl:for-each>
		
	</xsl:template>
	
		
</xsl:stylesheet>
