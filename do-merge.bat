REM set up environment variables
call env

REM Merge all the schemas into one big file

call copyxml
cd xml
java -cp ..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\%TEMPDIR%\MERGED.$$$
cd ..


