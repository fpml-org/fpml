<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE version [

<!-- version definitions (in XML entities) -->
<!ENTITY % fpml.version.entities SYSTEM "../../fpml-version-entities.ent">
%fpml.version.entities;

]>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
	<xsl:param name="view" select="'confirmation'"/>
	<xsl:param name="master" select="$view = 'master' or $view = 'MASTER'"/>
	<xsl:variable name="prefix">
		<xsl:choose>
			<xsl:when test="$master">../../schema/</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="concat('../../../xml/',$view,'/')"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="suffix">
		<xsl:choose>
			<xsl:when test="$master" />
			<xsl:otherwise>
				<xsl:value-of select="'-&fpml.version.file.number;'"/>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:text>.xsd</xsl:text>
	</xsl:variable>

	<xsl:variable name="sharedSchema" select="document(concat($prefix,'fpml-shared',$suffix))/xsd:schema"/>
	<xsl:variable name="irdSchema" select="document(concat($prefix,'fpml-ird',$suffix))/xsd:schema"/>
	<xsl:variable name="eqdSchema" select="document(concat($prefix,'fpml-eqd',$suffix))/xsd:schema"/>
	<xsl:variable name="eqsSchema" select="document(concat($prefix,'fpml-return-swaps',$suffix))/xsd:schema"/>
	<xsl:variable name="cdSchema" select="document(concat($prefix,'fpml-cd',$suffix))/xsd:schema"/>
	<xsl:variable name="fxSchema" select="document(concat($prefix,'fpml-fx',$suffix))/xsd:schema"/>	
	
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
