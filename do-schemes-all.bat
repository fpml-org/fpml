@echo off
rem Copyright (c) 2002-2023
REM Generate the XML files and documentation for the schemes

call do-scheme-files.bat
call scheme-html.bat

rem "extern\7-Zip\7z.exe" a -tzip "%MASTERSCHEMADIR%%ZIPEXTENSION%" "%MASTERSCHEMADIR%"
"extern\7-Zip\7z.exe" a -tzip codelist_enhanced_sample%ZIPEXTENSION% codelist_enhanced_sample

rem move %MASTERSCHEMADIR%%ZIPEXTENSION% %XMLDIR%\%MASTERSCHEMADIR%%ZIPEXTENSION%
move codelist_enhanced_sample%ZIPEXTENSION% %SCHEMEDIRENHANCED%\codelist_enhanced_sample%ZIPEXTENSION%