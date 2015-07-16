<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format">
	<xsl:key name="terms" match="//termdef" use="@id"/>
	<xsl:key name="functions" match="//function" use="@id"/>
	<xsl:template match="bullets" mode="documentation">
		<ul>
			<xsl:apply-templates mode="documentation"/>
		</ul>
	</xsl:template>
	<xsl:template match="bullet" mode="documentation">
		<li>
			<xsl:apply-templates mode="documentation"/>
		</li>
	</xsl:template>
	<xsl:template match="para" mode="documentation">
		<p>
			<xsl:apply-templates mode="documentation"/>
		</p>
	</xsl:template>
	<xsl:template match="emph" mode="documentation">
		<span class="emph">
			<xsl:apply-templates mode="documentation"/>
		</span>
	</xsl:template>
	<xsl:template match="el" mode="documentation">
		<span class="element">
			<xsl:value-of select="text()"/>
		</span>
	</xsl:template>
	<xsl:template match="condition" mode="documentation">
		<span class="element">[<xsl:value-of select="text()"/>]</span>
	</xsl:template>
	<xsl:template match="value" mode="documentation">
		<xsl:if test="@type='string'">"</xsl:if>
		<span class="value">
			<xsl:value-of select="text()"/>
		</span>
		<xsl:if test="@type='string'">"</xsl:if>
	</xsl:template>
	<xsl:template match="term" mode="documentation">
		<a href="#{@ref}">
			<xsl:value-of select="key('terms',@ref)/@name"/>
		</a>
	</xsl:template>
	<xsl:template match="ruleref" mode="documentation">
		<a href="#{@ref}">
			<xsl:value-of select="@ref"/>
		</a>
	</xsl:template>
	<xsl:template match="definitions">
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="termdef">
		<a name="{@id}"/>
		<div class="termdef">
			<span class="emph">Term: </span>
			<span class="termname">
				<xsl:value-of select="@name"/>
			</span>
			<div style="margin-top:0.5em">
				<xsl:apply-templates mode="documentation"/>
			</div>
		</div>
	</xsl:template>
	<xsl:template match="globalConditions">
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="englishDescription">
		<p>
			<xsl:apply-templates mode="documentation"/>
		</p>
	</xsl:template>
	<xsl:template match="namespace">
		<p>
			<xsl:apply-templates  mode="documentation"/>
		</p>
	</xsl:template>
	<xsl:template match="context" mode="documentation">
		(context: <xsl:apply-templates mode="documentation"/>)
	</xsl:template>
	<xsl:template match="para">
		<p>
			<xsl:apply-templates mode="documentation"/>
		</p>
	</xsl:template>
	<xsl:template match="condition">
		<a name="{@id}"/>
		<div class="termdef">
			<span class="emph">Condition: </span>
			<span class="termname">
				<xsl:value-of select="@id"/>
			</span>
			<div style="margin-top:0.5em">
				<xsl:apply-templates mode="documentation"/>
			</div>
		</div>
	</xsl:template>
	<!-- functions START -->
	<xsl:template match="functions">
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="functions/function[@definition]">
		<a name="{@id}"/>
		<div class="termdef">
			<span class="emph">Function: </span>
			<span class="termname">
				<xsl:value-of select="@id"/>
			</span>
			<div style="margin-top:0.5em">
				<xsl:apply-templates mode="documentation"/>
			</div>
		</div>
	</xsl:template>
	<xsl:template match="function" mode="documentation">
		<a href="rules-functions.html#{@href}" target="_blank">
			<xsl:value-of select="@href"/>
		</a>
	</xsl:template>
	<xsl:template match="name" mode="documentation">
		<span class="element"><xsl:value-of select="text()"/></span>
	</xsl:template>
	<xsl:template match="type" mode="documentation">
		(<xsl:apply-templates mode="documentation"/>)
	</xsl:template>
	<xsl:template match="parameters" mode="documentation">
		<ul>
			<xsl:apply-templates mode="documentation"/>
		</ul>
	</xsl:template>
	<xsl:template match="parameter" mode="documentation">
		<li>
			parameter: <xsl:apply-templates mode="documentation"/> 
			<xsl:if test="@minOccurs or @maxOccurs">
				<xsl:if test="not(@minOccurs=1) or @maxOccurs">(</xsl:if><xsl:if test="@minOccurs>1">min=<xsl:value-of select="@minOccurs"/>, </xsl:if> <xsl:if test="@maxOccurs">max=<xsl:value-of select="@maxOccurs"/></xsl:if><xsl:if test="not(@minOccurs=1) or @maxOccurs">)</xsl:if>
			</xsl:if>
		</li>
	</xsl:template>
	<xsl:template match="result" mode="documentation">
		<ul><li>
			result: <xsl:apply-templates mode="documentation"/>
		</li></ul>
	</xsl:template>
	<xsl:template match="test" mode="documentation">
		<ul><li>
			test: <xsl:apply-templates mode="documentation"/>
		</li></ul>
	</xsl:template>
	<!-- functions END -->
	<xsl:template name="showrule">
		<xsl:param name="rule"/>
		<div id="{@id}" class="rule" style="padding:3px;margin-bottom:2em;margin-top:2em;">
			<xsl:attribute name="class">
				<xsl:choose>
					<xsl:when test="$rule/@status='wip'">
						<xsl:value-of select="'rulewip'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'rule'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<div style="padding:2px">
				<span class="emph">
					<xsl:value-of select="$rule/@id"/>
				</span>
				<xsl:text> (</xsl:text>
				<xsl:value-of select="$rule/@severity"/>
				<xsl:text>)</xsl:text>
			</div>
			<!-- 
			<div style="padding:2px;">
				<span class="emph">Versions: </span><xsl:value-of select="$rule/@version-min"/> to <xsl:value-of select="$rule/@version-max"/>
			</div>
			-->
			<xsl:choose>
				<xsl:when test="count($rule/deprecated)!=0">
					<div style="padding:2px">
						<span class="emph">DEPRECATED: </span>
						<xsl:apply-templates select="$rule/deprecated" mode="documentation"/>
					</div>
				</xsl:when>
				<xsl:when test="count($rule/removed)!=0">
					<div style="padding:2px">
						<span class="emph">REMOVED: </span>
						<xsl:apply-templates select="$rule/removed" mode="documentation"/>
					</div>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="$rule/englishDescription">
						<div class="englishDescription">
							<span class="title">English Description:</span><br/>
								Context: <xsl:for-each select="$rule/context">
									<xsl:value-of select="node()"/>
									<xsl:if test="@datatype='yes'"><xsl:text> (complex type)</xsl:text></xsl:if>
									<br/>
								</xsl:for-each>
							<xsl:apply-templates select="$rule/englishDescription" mode="documentation"/>
						</div>
					</xsl:if>
					<xsl:if test="$rule/description">
						<div class="xpathDescription">
							<span class="title">XPath Description:</span><br/>
								Context: <xsl:for-each select="$rule/context">
									<xsl:if test="child::xpath">
										<xsl:value-of select="child::xpath"/>
									</xsl:if>
									<xsl:if test="not(child::xpath)">
										<xsl:value-of select="."/>
									</xsl:if>
									<br/>
								</xsl:for-each>
							<xsl:if test="$rule/condition">
								<div style="background-color:#d0d0d0">
								<xsl:if test="$rule/condition[@href]">
									<xsl:for-each select="$rule/condition[@href]">
										<xsl:text>[</xsl:text>
										<a href="#{@href}">
											<xsl:value-of select="@href"/>
										</a>
										<xsl:text>] </xsl:text>
									</xsl:for-each>
								</xsl:if>
								<xsl:if test="$rule/condition[not(@href)]">
									<xsl:for-each select="$rule/condition[not(@href)]">
										<xsl:text>[</xsl:text>
											<xsl:apply-templates mode="documentation"/>
										<xsl:text>] </xsl:text>
									</xsl:for-each>
								</xsl:if>
								</div>
							</xsl:if>
							<xsl:if test="$rule/function">
							<div style="background-color:#d0d0d0;margin-bottom:2px;">
								<span class="emph">Functions: </span>
								<xsl:for-each select="$rule/function">
									<a href="#{@href}">
										<xsl:value-of select="@href"/>
									</a>
									<xsl:text> </xsl:text>
								</xsl:for-each>
							</div>
							</xsl:if>
							<div style="background-color:#d0d0d0;padding:5px">
								<xsl:apply-templates select="$rule/description" mode="documentation"/>
							</div>
						</div>
					</xsl:if>
					<xsl:if test="count($rule/comment)!=0">
						<div class="comment">
							<span class="emph">Comment: </span>
							<xsl:apply-templates select="$rule/comment" mode="documentation"/>
						</div>
					</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="$showTestcases=1 and count($rule/testcases)!=0 and ($view='confirmation' or ($view='reporting' and contains($rule/@id, 'col')))">
				<div class="testCases">
					<xsl:text>Test cases: </xsl:text>
					<xsl:for-each select="$rule/testcases/valid">
						<xsl:text> </xsl:text>
						<a href="{concat('../xml/validation/valid-testcases/',@href)}" target="_blank">[Valid]</a>
					</xsl:for-each>
					<xsl:for-each select="$rule/testcases/invalid">
						<xsl:text> </xsl:text>
						<a href="{concat('../xml/validation/invalid-testcases/',@href)}" target="_blank">[Invalid]</a>
					</xsl:for-each>
					<!--
					<div>
						<span class="emph">Test cases</span>
					</div>
					<div>
						<span class="emph">Valid: </span>
						<xsl:for-each select="$rule/testcases/valid">
							<a href="{concat(/rules/@testCaseBase,@href)}">
								<xsl:value-of select="@href"/>
							</a>
							<xsl:text> </xsl:text>
						</xsl:for-each>
					</div>
					<div>
						<span class="emph">Invalid: </span>
						<xsl:for-each select="$rule/testcases/invalid">
							<a href="{concat(/rules/@testCaseBase,@href)}">
								<xsl:value-of select="@href"/>
							</a>
							<xsl:text> </xsl:text>
						</xsl:for-each>
					</div>
-->
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="rulenotapplicable">
		<xsl:param name="rule"/>
		<div id="{@id}" class="rule" style="padding:3px;margin-bottom:2em;margin-top:2em;">
			<xsl:attribute name="class">
				<xsl:choose>
					<xsl:when test="$rule/@status='wip'">
						<xsl:value-of select="'rulewip'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'rule'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<div style="padding:2px">
				<span class="emph">
					<xsl:value-of select="$rule/@id"/>
				</span>
				<xsl:text> (rule does not apply to this view)</xsl:text>
			</div>
		</div>
	</xsl:template>
	<xsl:template match="link" mode="documentation">
		<xsl:if test="@url and @uri">
			<xsl:value-of select="."/>(<a href="{@url}">
				<xsl:value-of select="@uri"/>
			</a>) </xsl:if>
		<!-- 20070912 LL: modified to open URL in new browser window when source <link> contains attribute "external" e.g., <link external="true"... -->
		<xsl:if test="@url and not(@uri) and not(@external)">
			<a class="web" href="{@url}">
				<xsl:value-of select="."/>
			</a>
		</xsl:if>
		<xsl:if test="@url and not(@uri) and @external">
			<a class="web" href="{@url}" target="_blank" title="Link opens in new window.">
				<xsl:value-of select="."/>
			</a>
		</xsl:if>
		<xsl:if test="@href ">
			<a class="web" href="{@href}">
				<xsl:value-of select="."/>
			</a>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
