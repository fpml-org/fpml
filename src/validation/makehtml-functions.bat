@echo off
rem Created: 08/2008
rem Copyright ISDA 2009
rem
rem Translates an english language rule file from XML to HTML for
rem publication.

java -jar ..\..\extern\saxon.jar -o rules-functions.html rules-functions.xml XSL\rule_functions.xsl
goto done


:done
