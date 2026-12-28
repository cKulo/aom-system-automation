/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)

call SysCls
say ""
say "AOM Remote Services, Speaker Service started at" time() "on" GetDate()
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
mParm~syntax("  AOMrsSpeaker  EXEC   [ QUEUE( queue-name ) ]")
mParm~syntax("")
mParm~syntax("                CMD      STATUS | STOP")
mParm~syntax("                       [ QUEUE( queue-name ) ]")
mParm~syntax("")

mParm~rsvwd("MODE default(EXEC) help('Processing Mode')")
mParm~name("EXEC alias('RUN, START') subcmd(EXECMODE)")
mParm~name("CMD alias(COMMAND) subcmd(CMDMODE)")

mParm~subf('EXECMODE')
mParm~keywd('QNKEYWD')
mParm~name('QUEUE subfield(QNFLD)')

mParm~subf('CMDMODE')
mParm~rsvwd("REQUEST prompt('Command String') help('Command to Execute')")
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
else QueueName = RxqPrefix'SPEAKER'

select
   when ProcMode = 'EXEC' then do
		AOMRS_SemName = left('AOMRS_Speaker:' || QueueName, 63)
		AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
		RC = SysRequestMutexSem(AOMRS_SemHandle,1)
		if RC \= 0 & RC \= 128 then do
			say TRXid~Exec 'is already active for queue' QueueName
			exit
			end
		SpeakerQueue = .AOMrsQueue~new(TRXid, QueueName)
   	Speaker = .OLEObject~New("SAPI.SpVoice")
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
   
do forever
	drop Data.
	q. = SpeakerQueue~PullAOMrsQueue(-1)

	if q.AOQCMD \= '' then do
		q.AOQCMD = q.AOQCMD~translate
		select
			when q.AOQCMD = 'STATUS' then do
				Data.1 = q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
        		Data.2 = right(queued(),9) 'Message(s) on Queue' SpeakerQueue~name
	        	Data.0 = 2
				end

			when q.AOQCMD = 'STOP' then do
				Data.1 = q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
  	         Data.2 = "Speaker Service is stopping ...."
				Data.0 = 2
				end

			otherwise
        	Data.0 = 1
        	Data.1 = "Invalid Queue Command:" q.AOQCMD
			end

		do d = 1 to Data.0
			say Data.d
			end
		if q.AOQQNAME \= '' then do
	  		SpeakerQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
  			end

		if q.AOQCMD = 'STOP' then leave
		iterate
		end

	do i = 1 to q.AOQLINE.0
     	say aodate() aotime() q.AOQEXEC~left(18) '  ' q.AOQLINE.i
     	Speaker~Speak(q.AOQLINE.i, 1 + 2)
     	Speaker~WaitUntilDone(-1)
		end
	if q.AOQQNAME \= '' then do
     	Data.0 = 1
     	Data.1 = "Done ..."
  		SpeakerQueue~QueueAOMrsQueue(q.AOQQNAME, 0,, Data.)
		end
			
	end

return


::REQUIRES 'winsystm.cls'
::REQUIRES 'AOMRS.CLS'
::REQUIRES 'PARSE.CLS'
