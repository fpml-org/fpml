<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE version [

<!-- version definitions (in XML entities) -->
<!ENTITY % fpml.version.entities SYSTEM "../../fpml-version-entities.ent">
%fpml.version.entities;

]>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format">

	<xsl:param name="releaseDate" select="'&fpml.version.urn.date;'"/>
	<!--<xsl:param name="releaseURI" select="concat('http://www.fpml.org/spec/2004/FpML-4-1/',$releaseDate)"/>-->
	<xsl:param name="releaseURI" select="'&fpml.latest.version.uri;'"/>	
	<xsl:param name="showTestcases" select="1"/>
	<xsl:param name="showSchemaInfo" select="0"/> <!--value should be set to 1 in case we want to publish all types referring to to the context-->
	
</xsl:stylesheet>
