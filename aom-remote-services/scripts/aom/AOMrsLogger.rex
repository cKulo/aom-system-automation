/* Rexx */

parse source Src
TRXid = .LoggerTRX~new(Src)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)

call SysCls
say ""
say "AOM Remote Services, System Logger started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end


mParm = .PARSE~new
mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("  AOMrsLogger  EXEC   [ QUEUE( queue-name ) ]")
mParm~syntax("")
mParm~syntax("               CMD      RESET | STATUS | STOP")
mParm~syntax("                      [ QUEUE( queue-name ) ]")
mParm~syntax("")

mParm~rsvwd("MODE default(EXEC) help('Processing Mode')")
mParm~name("EXEC alias('RUN, START') subcmd(EXECMODE)")
mParm~name("CMD alias(COMMAND) subcmd(CMDMODE)")

mParm~subf('EXECMODE')
mParm~keywd('QNKEYWD')
mParm~name('QUEUE subfield(QNFLD)')

mParm~subf('CMDMODE')
mParm~rsvwd("REQUEST prompt('Command String') help('Command to Execute')")
mParm~name("RESET")
mParm~name("STATUS")
mParm~name("STOP")
mParm~keywd('QNKEYWD')
mParm~name('QUEUE subfield(QNFLD)')

mParm~subf('QNFLD')
mParm~ident("QUEUE first(ALPHA) other(ANY) prompt('Queue Name') help('Name of REXX Queue')")

mParm~endp

PDL. = mParm~parse(arg(1), 'HELP')
if PDL.SYNTAX > 0 then return

RxqPrefix = GetSettings('RexxQueuePrefix')

ProcMode = PDL.MODE.DATA

if min(wordpos('PRESENT', PDL.QUEUE.FLAGS),1) then do
	QueueName = PDL.QUEUE.DATA.1
	if substr(QueueName, 1, length(RxqPrefix)) \= RxqPrefix then QueueName = RxqPrefix||QueueName
	end
else QueueName = RxqPrefix'LOG'

select
   when ProcMode = 'EXEC' then do
		AOMRS_SemName = left('AOMRS_Logger:' || QueueName, 63)
		AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
		RC = SysRequestMutexSem(AOMRS_SemHandle,1)
		if RC \= 0 & RC \= 128 then do
			say TRXid~Exec 'is already active for queue' QueueName
			exit
			end
		LogQueue = .AOMrsQueue~new(TRXid, QueueName)
   	end
   when ProcMode = 'CMD' then do
		Command = PDL.REQUEST.DATA
      MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name,, Command)
      q. = MyQueue~PullAOMrsQueue(30, 'A Timeout has occurred !')
      do i = 1 to q.AOQLINE.0
        	say q.AOQLINE.i
        	end
   	exit
   	end
   end
   
call SetTimer

say "Logging now to" MakeDirectory()

LogFiles = .directory~new

RC = SysSetPriority('HIGH', 'TIME_CRITICAL')

do forever
	drop Data.
	q. = LogQueue~PullAOMrsQueue(-1)

	if q.AOQCMD \= '' then do
		q.AOQCMD = q.AOQCMD~translate
		select
			when q.AOQCMD = 'RESET' then do
				d = 1
				Data.d = "RESET command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
				call MakeDirectory
				a. = LogFiles~MakeArray
				SuppName = LogFiles~Supplier
				do while SuppName~Available
					LogFile = SuppName~Item
					LogFile~command('FLUSH')
					LogFile~command('CLOSE')
					d = d + 1
					Data.d = 'Reset done for' SuppName~Index LogFiles~Remove(SuppName~Index)
					SuppName~Next
					end
				d = d + 1
				Data.d = "Logging now to" pctD || pctP
				Data.0 = d

				Midnight~cancel
				call SetTimer
				end

			when q.AOQCMD = 'STATUS' then do
	        	Data.0 = 2
				Data.1 = q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
        		Data.2 = right(queued(),9) 'Message(s) on Queue' LogQueue~name
				end

			when q.AOQCMD = 'STOP' then do
  	         d = 1
				Data.d = q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
				d = d + 1
  	         Data.d = "System Logger is stopping ...."
				a. = LogFiles~MakeArray
				SuppName = LogFiles~Supplier
				do while SuppName~Available
					LogFile = SuppName~Item
					LogFile~command('FLUSH')
					LogFile~command('CLOSE')
					d = d + 1
					Data.d = 'Close done for' SuppName~Index LogFiles~Remove(SuppName~Index)
					SuppName~Next
					end
				Data.0 = d
				Midnight~cancel
				end

			otherwise
        	Data.0 = 1
        	Data.1 = "Invalid Queue Command:" q.AOQCMD
			end

		do d = 1 to Data.0
			say Data.d
			end
		if q.AOQQNAME \= '' then do
	  		LogQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
  			end

		if q.AOQCMD = 'STOP' then leave
		iterate
		end
			
	if LogFiles~HasIndex(q.AOQEXEC) then do
		LogFile = LogFiles[q.AOQEXEC]
		end
	else do
		parse var q.AOQEXEC Output.Exec StreamName Extension
		parse var Output.Exec Output.Name '.' .
		RTO. = GetRunTimeOptions(Output.Exec)
		if StreamName = 'ERROR' then do
			Output.Dest = RTO.ErrorDest
			Output.Ext = '.error.log'
			end
		else do
			Output.Dest = RTO.OutputDest
			Output.Ext = '.log'
			end
		pctT = time('Long')~translate(' ',':.')~space(0)
		LogFileName = BuildFileName(Output.Dest, pctD, pctP, Output.Name, Extension, pctT, Output.Ext)
		say 'Logging output from' q.AOQEXEC 'to' LogFileName
		LogFile = .stream~new(LogFileName)
		LogFile~command('OPEN WRITE APPEND SHARED NOBUFFER')
		LogFiles~put(LogFile, q.AOQEXEC)
		end
	do i = 1 to q.AOQLINE.0
		LogFile~lineout(q.AOQLINE.i)
		end
	end

return

MakeDirectory:
   pct = GetSettings('LogDirectory')
   pctD = filespec('Drive', pct)
   pctP = filespec('Path', pct'\'SubDirName()~left(4)'\')
   call SysMkDir pctD || pctP
   pctP = filespec('Path', pct'\'SubDirName()~left(4)'\'SubDirName()~left(7)'\')
   call SysMkDir pctD || pctP
   pctP = filespec('Path', pct'\'SubDirName()~left(4)'\'SubDirName()~left(7)'\'SubDirName()'\')
   call SysMkDir pctD || pctP
   return pctD || pctP

SubDirName:

--	return GetDate()  translate(time(),'.',':')
	return GetDate()

SetTimer: 
	TimerData.1 = 'Timer Event to close and reopen all logfiles'
	qCMD = .message~new(LogQueue, 'QueueAOMrsQueue', 'I', LogQueue~Name,,, TimerData., 'RESET')
	atMidnight = '00:00:00'
--	atMidnight = '20'
	Midnight = .alarm~new(atMidnight, qCMD)
	return


Halt:
Syntax:

	Midnight~cancel
	
 	Say 'Terminated by user interrupt'
	Condition.Type        = condition("c")                               
	Condition.Description = condition("d")                               
	Condition.State       = condition("s")                               
	Condition.Location    = SIGL                                         
	Condition.Source      = strip(sourceline(SIGL),"t")                  
                                                                     
	Say 'Invocation Mode' Mode                         
	Say 'Exception type' Condition.Type                
	Say 'Exception state' Condition.State              
	Say 'Source line #' Condition.Location             
	Say 'Source' Condition.Source                      

	return

::REQUIRES 'winsystm.cls'
::REQUIRES 'AOMRS.CLS'
::REQUIRES 'PARSE.CLS'


::CLASS LoggerTRX SUBCLASS AOMrsTRX
::METHOD init

	expose GLB.

	GLB.TraceOpt = 'O'
	RC = trace(GLB.TraceOpt)

	use arg Src, pctQ

	parse var Src Environment Mode Path
	self~Environment = Environment~translate
	self~Mode = Mode~translate
	self~Path = filespec('path',Path)
	self~Exec = filespec('name',Path)~translate
	self~Name = left(self~Exec, min(lastpos('.',self~Exec)-1, length(self~Exec)))~translate

	pctD = 'C:'
	pctP = 'C:\Program Files\AOM Remote Services\Logs\'
	pctN = self~Name
	if arg(2,'Omitted') then pctQ = ''

	self~TraceOpt = 'i'
	self~ErrorDest = pctP || self~Name'.error.log'
	self~OutputDest = pctP || self~Name'.log'

	p = .AOMrsRegistry~new
	if p~InitCode = 0 then do
		RTO. = p~GetRunTimeOptions(self~Exec)
		pct = p~GetSettings('LogDirectory')
		pctD = filespec('Drive', pct)
		pctP = filespec('Path', pct'\')
		p~close
		self~TraceOpt = RTO.TraceOpt
		self~ErrorDest = RTO.ErrorDest
		self~OutputDest = RTO.OutputDest
		end

	pctT = time('Long')~translate(' ',':.')~space(0)
	self~ErrorDest = BuildFileName(self~ErrorDest, pctD, pctP, pctN, pctQ, pctT, '.error.log')
	self~OutputDest = BuildFileName(self~OutputDest, pctD, pctP, pctN, pctQ, pctT, '.log')

	.local['ERROR']~destination(.AOMrsLog~new('ERROR', Src, self~ErrorDest))
	.local['OUTPUT']~destination(.AOMrsLog~new('OUTPUT', Src, self~OutputDest))
