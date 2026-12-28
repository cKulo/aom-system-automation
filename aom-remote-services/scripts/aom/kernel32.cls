
if RxFuncQuery('RxFuncDefine') then do
	call RxFuncAdd 'RxFuncDefine', 'gci', 'RxFuncDefine'
	end

if RxFuncQuery('GciFuncDrop') then do
	call RxFuncAdd 'GciFuncDrop', 'gci', 'GciFuncDrop'
	end

Do i = 1 To sourceline()
   Line = sourceline(i)                                      
   If Line~word(1) = "::ROUTINE" then do
      RC = GCIFuncDrop("f"Line~word(2))
      End                                                    
   End                                                       


::ROUTINE ExitProcess PUBLIC

	if RxFuncQuery('fExitProcess') then do
      stem.calltype = "stdcall"
      stem.0 = 1
      stem.1.type = "integer16"
      stem.1.name = "Exit Code"
      stem.return.type = "char"
      RC = RxFuncDefine("fExitProcess", "kernel32.dll", "ExitProcess", stem.)
      end

   args.0 = 1
   args.1.value = arg(1)
   RC = fExitProcess(args.)
   
   return RC


::ROUTINE FindFirstFile PUBLIC


   stem.calltype = "stdcall as function"
   stem.0 = 2
   stem.1.type = "indirect string256"
   stem.2.type = "indirect container"
   stem.2.0 = 8                                 /* WIN32_FIND_DATA */
   stem.2.1.type = "unsigned"                     /* FileAttributes */
   stem.2.2.type = "unsigned64"                   /* Creation */
   stem.2.3.type = "unsigned64"                   /* Access */
   stem.2.4.type = "unsigned64"                   /* Write */
   stem.2.5.type = "unsigned64"                   /* Size */
   stem.2.6.type = "unsigned64"                   /* Reserved */
   stem.2.7.type = "string259"                    /* FileName */
   stem.2.8.type = "string13"                     /* AlternateFileName */
   stem.return.type = "integer"
   
   RC = GCIFuncDrop("findfirstfile")
   RC = RxFuncDefine("FindFirstFile", "kernel32", "FindFirstFileA", stem.)
   

::ROUTINE GetComputerName PUBLIC

	if RxFuncQuery('fGetComputerName') then do
      stem.calltype = "stdcall as function"
      stem.0 = 2
      stem.1.type = "indirect string255"
      stem.1.name = "Buffer"
      stem.2.type = "indirect integer32"
      stem.2.name = "Size"
      stem.return.type = "integer8"
      stem.return.name = "Last Error Code"
      RC = RxFuncDefine("fGetComputerName", "kernel32.dll", "GetComputerNameA", stem.)
      end

	args.0 = 2
	args.1.value = ""
	args.2.value = 255
   RC = fGetComputerName(args.)
   
   ComputerName = args.1.value
   lComputerName = args.2.value
   
   return ComputerName


::ROUTINE GetComputerNameEx PUBLIC

	if RxFuncQuery('fGetComputerNameEx') then do
      stem.calltype = "stdcall as function"
      stem.0 = 3
      stem.1.type = "integer8"
      stem.1.name = "Computer Name Format"
      stem.2.type = "indirect string255"
      stem.2.name = "Buffer"
      stem.3.type = "indirect integer32"
      stem.3.name = "Size"
      stem.return.type = "integer8"
      stem.return.name = "Last Error Code"
      RC = RxFuncDefine("fGetComputerNameEx", "kernel32.dll", "GetComputerNameExA", stem.)
      end

	args.0 = 3
	args.1.value = arg(1)
	args.2.value = ""
	args.3.value = 255
   RC = fGetComputerNameEx(args.)
   
   ComputerName = args.2.value
   lComputerName = args.3.value
   
   return ComputerName


::ROUTINE GetCurrentProcessId PUBLIC

	if RxFuncQuery('fGetCurrentProcessId') then do
      stem.calltype = "stdcall as function"
      stem.0 = 0
      stem.return.type = "integer32"
      stem.return.name = "Thread Identifier"
      RC = RxFuncDefine("fGetCurrentProcessId", "kernel32.dll", "GetCurrentProcessId", stem.)
      end

	args.0 = 0
   ThreadId = fGetCurrentProcessId(args.)
   
   return ThreadId


::ROUTINE GetCurrentThread PUBLIC

	if RxFuncQuery('fGetCurrentThread') then do
      stem.calltype = "stdcall as function"
      stem.0 = 0
      stem.return.type = "integer32"
      stem.return.name = "Thread Handle"
      RC = RxFuncDefine("fGetCurrentThread", "kernel32.dll", "GetCurrentThread", stem.)
      end

	args. = 0
   ThreadId = fGetCurrentThread(args.)
   
   return ThreadId


::ROUTINE GetCurrentThreadId PUBLIC

	if RxFuncQuery('fGetCurrentThreadId') then do
      stem.calltype = "stdcall as function"
      stem.0 = 0
      stem.return.type = "integer32"
      stem.return.name = "Thread Identifier"
      RC = RxFuncDefine("fGetCurrentThreadId", "kernel32.dll", "GetCurrentThreadId", stem.)
      end

	args. = 0
   ThreadId = fGetCurrentThreadId(args.)
   
   return ThreadId


::ROUTINE GetLocalTime PUBLIC

trace 'I'
	if RxFuncQuery('fGetLocalTime') then do
      stem.calltype = "stdcall"
      stem.0 = 1
	   stem.1.type = "indirect container"
      stem.1.0 = 8
      stem.1.1.type = "unsigned16"
      stem.1.2.type = "unsigned16"
      stem.1.3.type = "unsigned16"
      stem.1.4.type = "unsigned16"
      stem.1.5.type = "unsigned16"
      stem.1.6.type = "unsigned16"
      stem.1.7.type = "unsigned16"
      stem.1.8.type = "unsigned16"
      stem.return.type = ""
      RC = RxFuncDefine("fGetLocalTime", "kernel32.dll", "GetLocalTime", stem.)
      end

	args. = 0
	args.1.value = 8
   call fGetLocalTime args.
   
   SystemTime.!Year = args.1.1.value
   SystemTime.!Month = args.1.2.value
   SystemTime.!DayOfWeek = args.1.3.value
   SystemTime.!Day = args.1.4.value
   SystemTime.!Hour = args.1.5.value
   SystemTime.!Minute = args.1.6.value
   SystemTime.!Second = args.1.7.value
   SystemTime.!Milliseconds = args.1.8.value
   
   return SystemTime.


::ROUTINE GetSystemTime PUBLIC

/*
   The GetSystemTime function retrieves the current system date and time.
   The system time is expressed in Coordinated Universal Time (UTC).
*/

	if RxFuncQuery('fGetSystemTime') then do
      stem.calltype = "stdcall"
      stem.0 = 1
	   stem.1.type = "indirect container"
      stem.1.0 = 8
      stem.1.1.type = "unsigned16"
      stem.1.2.type = "unsigned16"
      stem.1.3.type = "unsigned16"
      stem.1.4.type = "unsigned16"
      stem.1.5.type = "unsigned16"
      stem.1.6.type = "unsigned16"
      stem.1.7.type = "unsigned16"
      stem.1.8.type = "unsigned16"
      stem.return.type = ""
      RC = RxFuncDefine("fGetSystemTime", "kernel32.dll", "GetSystemTime", stem.)
      end

	args. = 0
	args.1.value = 8
   call fGetSystemTime args.
   
   SystemTime.!Year = args.1.1.value
   SystemTime.!Month = args.1.2.value
   SystemTime.!DayOfWeek = args.1.3.value
   SystemTime.!Day = args.1.4.value
   SystemTime.!Hour = args.1.5.value
   SystemTime.!Minute = args.1.6.value
   SystemTime.!Second = args.1.7.value
   SystemTime.!Milliseconds = args.1.8.value
   
   return SystemTime.


::ROUTINE GetTimeZoneInformation PUBLIC
trace 'I'
	if RxFuncQuery('fGetTimeZoneInformation') then do

      stem.calltype = "stdcall as function"
      stem.0 = 1
      stem.1.type = "indirect container"
      stem.1.0 = 21
      stem.1.1.type = "integer32"
      stem.1.2.type = "indirect string32"
      stem.1.3.type = "unsigned16"
      stem.1.4.type = "unsigned16"
      stem.1.5.type = "unsigned16"
      stem.1.6.type = "unsigned16"
      stem.1.7.type = "unsigned16"
      stem.1.8.type = "unsigned16"
      stem.1.9.type = "unsigned16"
      stem.1.10.type = "unsigned16"
      stem.1.11.type = "integer32"
      stem.1.12.type = "indirect string32"
      stem.1.13.type = "unsigned16"
      stem.1.14.type = "unsigned16"
      stem.1.15.type = "unsigned16"
      stem.1.16.type = "unsigned16"
      stem.1.17.type = "unsigned16"
      stem.1.18.type = "unsigned16"
      stem.1.19.type = "unsigned16"
      stem.1.20.type = "unsigned16"
      stem.1.21.type = "integer32"
      stem.return.type = "integer32"

      RC = RxFuncDefine("fGetTimeZoneInformation", "kernel32.dll", "GetTimeZoneInformation", stem.)
      end

	args. = 0
	args.1.value = 21
	args.1.2.value = source
	args.1.12.value = source
   RC = fGetTimeZoneInformation(args)

do v over args.
	x = args.v
	end
	   
--   SystemTime.!Year = args.1.1.value
--   SystemTime.!Month = args.1.2.value
--   SystemTime.!DayOfWeek = args.1.3.value
--   SystemTime.!Day = args.1.4.value
--   SystemTime.!Hour = args.1.5.value
--   SystemTime.!Minute = args.1.6.value
--   SystemTime.!Second = args.1.7.value
--   SystemTime.!Milliseconds = args.1.8.value
--   
   return SystemTime.


::ROUTINE GetVersionEx PUBLIC

	if RxFuncQuery('fGetVersionEx') then do
      stem.calltype = "stdcall as function"
      stem.0 = 1
      stem.1.type = "indirect container"
      stem.1.0 = 6
      stem.1.1.type = "unsigned32"
      stem.1.2.type = "unsigned32"
      stem.1.3.type = "unsigned32"
      stem.1.4.type = "unsigned32"
      stem.1.5.type = "unsigned32"
      stem.1.6.type = "string128"
      stem.return.type = "integer32"
      RC = RxFuncDefine("fGetVersionEx", "kernel32.dll", "GetVersionExA", stem.)
      end

	args. = 0
   args.1.value = 6
   args.1.1.value = 148
   RC = fGetVersionEx(args)
   if RC \= 0 then do
   	OsVersionInfo.!MajorVersion = args.1.2.value
   	OsVersionInfo.!MinorVersion = args.1.3.value
   	OsVersionInfo.!BuildNumber = args.1.4.value
   	OsVersionInfo.!PlatformId = args.1.5.value
   	OsVersionInfo.!CSDVersion = args.1.6.value
   	end
   else OsVersionInfo. = 'GetVersionEx failed'

   return OsVersionInfo.


::ROUTINE SuspendThread PUBLIC

	if RxFuncQuery('fSuspendThread') then do
      stem.calltype = "stdcall as function"
      stem.0 = 1
      stem.1.type = "integer16"
      stem.1.name = "Thread Handle"
      stem.return.type = "integer32"
      stem.return.name = "Suspend Count"
      RC = RxFuncDefine("fSuspendThread", "kernel32.dll", "SuspendThread", stem.)
      end

	args.0 = 1
   args.1.value = arg(1)
   args.1.name = "Thread Handle"
   RC = fSuspendThread(args.)
   
   return RC


::ROUTINE TerminateThread PUBLIC

	if RxFuncQuery('fTerminateThread') then do
      stem.calltype = "stdcall as function"
      stem.0 = 2
      stem.1.type = "integer16"
      stem.1.name = "Thread Handle"
      stem.2.type = "integer32"
      stem.2.name = "Exit Code"
      stem.return.type = "integer32"
      stem.return.name = "Return Code"
      RC = RxFuncDefine("fTerminateThread", "kernel32.dll", "TerminateThread", stem.)
      end

	args.0 = 2
   args.1.value = arg(1)
   args.1.name = "Thread Handle"
   args.2.value = arg(2)
   args.2.name = "Exit Code"
   RC = fTerminateThread(args.)
   
   return RC


