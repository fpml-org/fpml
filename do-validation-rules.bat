@echo off
rem Creates the individual validation rule HTML files and directory

java -jar extern\saxon.jar -o html\validation-rules\rules-english-cd.html src\validation\rules-english-cd.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-eqd.html src\validation\rules-english-eqd.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-fx.html src\validation\rules-english-fx.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-ird.html src\validation\rules-english-ird.xml src\validation\XSL\rule_grouped.xsl
rem java -jar extern\saxon.jar -o html\validation-rules\rules-english-repo.html src\validation\rules-english-repo.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-bp.html src\validation\rules-english-bp.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-pr.html src\validation\rules-english-pr.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-shared.html src\validation\rules-english-shared.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-ref.html src\validation\rules-english-ref.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-loan.html src\validation\rules-english-loan.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-english-msg.html src\validation\rules-english-msg.xml src\validation\XSL\rule_grouped.xsl
java -jar extern\saxon.jar -o html\validation-rules\rules-functions.html src\validation\rules-functions.xml src\validation\XSL\rule_functions.xsl
copy src\validation\rules.css html\validation-rules
xcopy /i /q /y  src\validation\xquery html\validation-rules\xquery
