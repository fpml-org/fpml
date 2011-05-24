dim strOld, strNew, fso

strOld = WScript.Arguments.Item(0)
strNew = WScript.Arguments.Item(1)
Set fso=CreateObject("Scripting.FileSystemObject")

FindAndProcessExamples strOld,strNew 


Sub FindAndProcessExamples(strOld,strNew)
	dim folder

	Set folder = fso.getFolder("src")
	ProcessDir folder, strOld, strNew 
End Sub

Sub ProcessDir(folder, strOld,strNew)
   dim fc, f1, fname

    fname = folder.name
    if (left(fname, 1) = ".") then exit sub

   'Print "Processing Dir " & folder.name
   ' recursively process subfolders
   Set fc = folder.SubFolders
   For Each f1 in fc
	   fname = f1.name
	   if (instr(fname , "examples")) then
		   ProcessExampleDir f1, strOld, strNew 
	   else
		   ProcessDir f1, strOld, strNew 
	   end if
   Next
End Sub

Sub ProcessExampleDir(folder, strOld,strNew)
dim fc, f1, fname
    fname = folder.name
    if (left(fname, 1) = ".") then exit sub

   'Print "Processing Example Dir " & folder.name
   Set fc = folder.Files
   For Each f1 in fc
	   ProcessExample folder, f1, strOld, strNew 
   Next

   ' recursively process subfolders
   Set fc = folder.SubFolders
   For Each f1 in fc
	   ProcessExampleDir f1, strOld, strNew 
   Next
End Sub

Sub ProcessExample(folder, file, strOld, strNew)
   dim inStream, outFile, strTemp, fn, strOut, strPath, strSrc, strDest
   fn = file.Name
   if not (lcase(right(fn, 4)) = ".xml") then exit sub
   if instr(fn, "$") then exit sub
   if (left(fn, 1) = ".") then exit sub
   'Print "Working on " & folder.Path & "\" & file.Name

   strTemp = "$$$.txt"
   Set inStream = file.OpenAsTextStream(1, 0) 
   Set outFile = folder.CreateTextFile(strTemp, True)		' open for overwrite
   Do Until inStream.AtEndOfStream
      strLine = inStream.ReadLine
      strOut = Replace(strLine,strOld,strNew)
      outFile.WriteLine strOut 
   Loop
   inStream.close
   outFile.close
   on error resume next
   file.Delete
   
   'strPath = fso.GetAbsolutePathName(folder.name) & "\"
   strPath = folder.Path & "\"
   strSrc = strPath & strTemp
   strDest = strPath & fn
   'Print "Source is " & strSrc & ", Dest is "& strDest
   fso.MoveFile strSrc, strDest
   ' move to original location

End Sub

Sub Print(x)
   WScript.Echo x
End Sub

