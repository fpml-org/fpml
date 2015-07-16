dim fso
dim objFile
dim outFile
dim strOld
dim strNew
dim strFile
dim strTemp
Set fso=CreateObject("Scripting.FileSystemObject")
strOld = WScript.Arguments.Item(0)
strNew = WScript.Arguments.Item(1)
strFile = WScript.Arguments.Item(2)
strTemp = "$$$.txt"
Set objFile = fso.OpenTextFile(strFile)
Set outFile = fso.CreateTextFile(strTemp, true)
Do Until objFile.AtEndOfStream
   strLine = objFile.ReadLine
   strOut = Replace(strLine,strOld,strNew)
   outFile.WriteLine(strOut)
Loop
objFile.close
outFile.close
fso.DeleteFile(strFile)
fso.MoveFile strTemp, strFile



