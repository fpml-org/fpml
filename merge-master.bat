REM set up environment variables
call env

REM Merge all the schemas into one big file

cd src\schema
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\%TEMPDIR%\MASTER.$$$
cd ..\..


