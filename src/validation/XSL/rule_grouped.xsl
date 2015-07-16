<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE version [

<!-- version definitions (in XML entities) -->
<!ENTITY % fpml.version.entities SYSTEM "../../fpml-version-entities.ent">
%fpml.version.entities;

]>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format">

	<xsl:output indent="yes" method="html"/>



	<xsl:include href="rule_config.xsl"/>

	<xsl:include href="rule_common.xsl"/>

	<xsl:include href="rule_schema.xsl"/>



	<xsl:key name="contexts" match="//rule" use="context[1]"/>
	
	<xsl:key name="functions" match="//function" use="@href"/>
		

	<xsl:template match="/rules">

		<html>

			<head>

				<title><xsl:value-of select="@shortname"/> - FpML &fpml.version.number; Validation Rules - <xsl:value-of select="$releaseDate"/></title>

				<link rel="stylesheet" type="text/css" href="rules.css"/>

			</head>

			<body>

				<h1>

					FpML &fpml.version.number; Validation Rules - <xsl:value-of select="@name"/> (<xsl:value-of select="$view"/> view)

				</h1>

				

				<xsl:if test="@status='WorkInProgress'">

				  <div style="text-align:center;background-color:red;color:white;padding:2px;border: 1px solid black;font-size:1.5em;font-weight:bold">Work in Progress</div>

				</xsl:if>



				<div>

					<xsl:apply-templates select="introduction" mode="documentation"/>

				</div>



				<h2>Content</h2>

				<xsl:call-template name="maketoc"/>


				<xsl:if test="namespace">
					
					<h2 id="namespace">Namespace</h2>
					
					<xsl:apply-templates select="namespace"/>
					
				</xsl:if>

				<xsl:if test="definitions">

					<h2 id="definitions">Definitions</h2>

					<xsl:apply-templates select="definitions"/>

				</xsl:if>



				<xsl:if test="globalConditions">

					<h2 id="conditions">Conditions</h2>

					<xsl:apply-templates select="globalConditions"/>

				</xsl:if>

				<xsl:if test="//function">
					
					<h2 id="functions">Functions</h2>
					
					<xsl:apply-templates select="functions"/>
					<para>The following shared functions are used in the rules.</para>
					<ul>
						<xsl:for-each select="//function[generate-id(.) = generate-id(key('functions', @href))]">

							<li>	
								<a href="rules-functions.html#{@href}" target="_blank"><xsl:value-of select="@href"/></a>
							</li>
						</xsl:for-each>
					</ul>
				</xsl:if>
				

				<h2 id="rules">Rules</h2>

				<xsl:call-template name="rules"/>

			</body>

		</html>

	</xsl:template>

	

	<xsl:template name="maketoc">

		<ul>

			<xsl:if test="definitions">

				<li>

					<a href="#definitions">Definitions</a>

					<ul>

						<xsl:for-each select="definitions/termdef">

							<li>

								<a href="#{@id}"><xsl:value-of select="@name"/></a>

							</li>

						</xsl:for-each>

					</ul>

				</li>

			</xsl:if>
			<xsl:if test="namespace">
				<li>
					<a href="#namespace">Namespace</a>
				</li>
			</xsl:if>
			<xsl:if test="globalConditions">

				<li>

					<a href="#conditions">Conditions</a>

					<ul>

						<xsl:for-each select="globalConditions/precondition">

							<li>	

								<a href="#{@id}"><xsl:value-of select="@id"/></a>

							</li>

						</xsl:for-each>

					</ul>

				</li>

			</xsl:if>			
			<xsl:if test="//function">
				<li>
					<a href="#functions">Functions</a>
				</li>
				
			</xsl:if>


			<li>

				<a href="#rules">Rules</a>

			</li>

			<xsl:if test="count(//rule[@status='wip'])!=0">

				<li>

					Rules marked as Work in Progress

					<ul>

						<xsl:for-each select="//rule[@status='wip']">

							<li>

								<a href="#{@id}"><xsl:value-of select="@id"/></a>

							</li>

						</xsl:for-each>

					</ul>

				</li>

			</xsl:if>

			<xsl:if test="count(//rule[count(comment)!=0])!=0">

				<li>

					Rules with comments

					<ul>

						<xsl:for-each select="//rule[count(comment)!=0]">

							<li>

								<a href="#{@id}"><xsl:value-of select="@id"/></a>

							</li>

						</xsl:for-each>

					</ul>

				</li>

			</xsl:if>

		</ul>

	</xsl:template>

		

	<xsl:template name="rules">

		<h4>Unique contexts:</h4>

		<ul>

			<xsl:for-each select="rule[generate-id(.) = generate-id(key('contexts', context)[1])]">

				<li>

					<span class="element"><xsl:value-of select="context"/></span>

					<xsl:if test="context/@datatype='yes'">

						<xsl:text> (complex type)</xsl:text>

					</xsl:if>

					<xsl:text>: </xsl:text>

					<xsl:for-each select="../rule[context=current()/context]">

						<a href="#{@id}"><xsl:value-of select="@id"/></a><xsl:text> </xsl:text>

					</xsl:for-each>

				</li>

			</xsl:for-each>

			<li>

				<a href="#{generate-id(.)}depr">Deprecated rules</a>

			</li>

			<li>
				
				<a href="#{generate-id(.)}rmvd">Removed rules</a>
				
			</li>

		</ul>

		
		<!--<xsl:for-each select="rule[not(deprecated) and not(removed)]">
			<xsl:if test="not(@view) or ($view='master') or (not(contains(@view, $notview)) and (contains(@view, '!') or contains(@view, $view)))">
				<xsl:call-template name="showrule">

					<xsl:with-param name="rule" select="."/>

				</xsl:call-template>			
			</xsl:if>
		</xsl:for-each>-->

		<xsl:for-each select="rule[not(deprecated) and not(removed)]">
			<xsl:choose>
				<xsl:when test="not(@view) or ($view='master') or (not(contains(@view, $notview)) and (contains(@view, '!') or contains(@view, $view)))">
					<xsl:call-template name="showrule">
						<xsl:with-param name="rule" select="."/>
					</xsl:call-template>			
				</xsl:when>
				<xsl:otherwise>
					<xsl:call-template name="rulenotapplicable">
						<xsl:with-param name="rule" select="."/>
					</xsl:call-template>					
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
		

		<h4 id="{generate-id(.)}depr">Deprecated rules</h4>

		<xsl:for-each select="rule[deprecated]">

			<xsl:call-template name="showrule">

				<xsl:with-param name="rule" select="."/>

			</xsl:call-template>

		</xsl:for-each>
		
		<h4 id="{generate-id(.)}rmvd">Removed rules</h4>
		
		<xsl:for-each select="rule[removed]">
			
			<xsl:call-template name="showrule">
				
				<xsl:with-param name="rule" select="."/>
				
			</xsl:call-template>
			
		</xsl:for-each>
		
		<hr/>

		<!--<xsl:apply-templates/>-->

	</xsl:template>

	

	<xsl:template match="text()" mode="documentation">

		<xsl:copy/>

	</xsl:template>

	

	<xsl:template match="text()"/>



</xsl:stylesheet>

