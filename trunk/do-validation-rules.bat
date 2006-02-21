@echo off
rem Creates the individual validation rule HTML files and directory

java -jar extern\saxon.jar -o html\validation-rules\rules-english-cd.html src\validation\rules-english-cd.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-eqd.html src\validation\rules-english-eqd.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-fx.html src\validation\rules-english-fx.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-ird.html src\validation\rules-english-ird.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl

copy src\validation\rules.xsd html\validation-rules
copy src\validation\rules.css html\validation-rules
