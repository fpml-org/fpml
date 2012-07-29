REM set up environment variables
rem Copyright (c) 2002-2012
call env

REM Merge all the schemas into one big file

cd src\schema
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\%TEMPDIR%\MASTER.$$$
cd ..\..


