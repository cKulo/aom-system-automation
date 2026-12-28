/* Rexx */

parse Arg QueueName .

parse source Src
TRXid = .AOMrsTRX~new(Src, '_'QueueName)
rc = trace(TRXid~TraceOpt)

--signal on halt
--signal on syntax

say ""
say "AOM Remote Services, Queue Manager for" QueueName "started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

AOMRS_SemName = space(translate(TRXid~Name QueueName))
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 & RC \= 128 then do
	say TRXid~Exec 'is already active for queue' QueueName
 	call SysSleep(10)
	exit
	end

Registry = .WindowsRegistry~new
if Registry~InitCode \= 0 then do
   say 'Windows Registry services failed'
   return 8
	end

RegTrapKey = GetSettings('RegistryKey') || '\Traps\WTO'

assignedQueueName = CreateQueue(QueueName)
previousQueueName = RxQueue('Set', QueueName)

Match = .RegularExpression~new(, 'MINIMAL')

TokenHdr = SysQueryProcess('PID')'/'SysQueryProcess('TID')':'
numeric digits 12

--MaxMsgId = ''
Enum = 0

do forever
	call GetTrapsFromRegistry
   Msg = linein("QUEUE:")

	parse value GetRunTimeOptions(TRXid~Exec, 'TraceOption') with rc TraceOption
	if rc = 0 then do
	   rc = trace(TraceOption)
	   end

   parse var Msg HT +1,
   				  AORXQNM  (HT),
   				  AOMSGID  (HT),
                 AOTTYPE  (HT),
                 AOREPID  (HT),
                 AODATE   (HT),
                 AOTIME   (HT),
                 AOHMCNM  (HT),
                 AOOBJNM  (HT),
                 AOOBJID  (HT),
                 AOOBJTYP (HT),
                 AOALARM  (HT),
                 AOPRTY   (HT),
                 AOHELD   (HT),
                 AOMSGBC  (HT),
                 AOPROMPT (HT),
                 AOSYSID  (HT),
                 AOREFRSH (HT),
                 AOTEXT.0 (HT),
                 AOTEXT   (HT)

--	CR_LF   = '0d0a'x
--	parse var AOTEXT AOTEXT.1 (CR_LF) .

   CR_LF   = '0d0a'x
   tmpAOTEXT = AOTEXT
   do i = 1 to AOTEXT.0
      parse var tmpAOTEXT AOTEXT.i (CR_LF) tmpAOTEXT
      if AOTEXT.i~left(1) = '' then AOTEXT.i = AOTEXT.i~substr(2)
      end


--	if AOMSGID > MaxMsgID then do
--		MaxMsgID = AOMSGID
--		end
--	else do
--		-- skip this queue record if not ....
--		if AOREPID \= '' then parse var AOTEXT . MSGID .
--		if MSGID \= 'IEA371I' then do
--			say AODATE AOTIME AOHMCNM~strip AOMSGID left('++DUP',8) right(AOTEXT.0,2) AOTEXT.1
--			iterate
--			end
--		MaxMsgID = AOMSGID
--		end

--	say AODATE AOTIME AOHMCNM~strip AOMSGID left(AOSYSID,8) right(AOTEXT.0,2) AOTEXT.1

	header = AODATE AOTIME AOHMCNM~strip AOMSGID left(AOSYSID,8) right(AOTEXT.0,2)
	say header AOTEXT.1
  	do i = 2 to AOTEXT.0
	   say ' '~copies(header~length) AOTEXT.i
  	   end
   
-- if AOREPID = '' then parse var AOTEXT MsgId .
--	                else parse var AOTEXT . MsgId .

--	if AOREPID \= '' then parse var AOTEXT . AOTEXT

 	do iTrap over Trap.
		Match~parse(Trap.iTrap.Mask)
		if Match~match(AOTEXT) then do
			AOTRAP = strip(Trap.iTrap.Name)
			Token = TokenHdr || AOMSGID || iTrap
			if Option.Data~word(1)~left(3)~translate = 'LOG' then call DisplayMatch
	   	rc = shrvput('MATCH', Token , HT || AOTRAP || MSG)
	   	rc = RxWinExec(Action.Data Token Parm.Data)
	   	end
		end
	end

return


GetTrapsFromRegistry:

	if Registry~open(Registry~Local_Machine, RegTrapKey) \= 0 then do
	 	hTraps = Registry~Current_Key
		Enum. = Registry~getvalue(hTraps, 'Enum')
		if Enum >< Enum.Data then do
			say 'Loading Trap info from Registry ....'
			Enum = Enum.Data
      	drop Trap.
     	 	Registry~list(hTraps, RegistryTrap.)
     	 	t = 0
     	 	do iTrap over RegistryTrap.
     			if Registry~open(hTraps, RegistryTrap.iTrap) \= 0 then do
     				Status. = Registry~getvalue(, 'Status')
					if Status.Data~left(3)~translate = 'ENA' then do
     					Sysid.  = Registry~getvalue(, 'Sysid')
						do iSysid = 1 to words(Sysid.Data)
							SysId = word(Sysid.Data,iSysid)
							a = verify(Sysid, '*', 'M')
							m = compare(Sysid, AOSYSID)
							if m = a then leave
							end
						if m = a then do
							t = t+1
     						Option. = Registry~getvalue(, 'Option')
     						Mask.   = Registry~getvalue(, 'Mask')
     						Action. = Registry~getvalue(, 'Action')
	     					Parm.   = Registry~getvalue(, 'Parm')
	     					Trap.t.Name   = RegistryTrap.iTrap
	     					Trap.t.Status = Status.Data
	     					Trap.t.Option = Option.Data
	     					Trap.t.Sysid  = Sysid.Data
	     					Trap.t.Mask   = Mask.Data
	     					Trap.t.Action = Action.Data
	     					Trap.t.Parm   = Parm.Data
	     					end
     					end
     				Registry~close
      			end
      		end
      	drop RegistryTrap.
     		Registry~close(hTraps)
     		end
     	end
  	else do
  	   say 'Registry key \\HKEY_LOCAL_MACHINE\'RegTrapKey' not found:'
  	  	return 8
  		end
   return




DisplayMatch:

--   CR_LF   = '0d0a'x
--   do i = 1 to AOTEXT.0
--      parse var AOTEXT AOTEXT.i (CR_LF) AOTEXT
--      if AOTEXT.i~left(1) = '' then AOTEXT.i = AOTEXT.i~substr(2)
--      end

	header = 'MAT'  Token
	say header AOTTYPE'('AOTEXT.1')'
   say ' '~copies(header~length) 'TRAP('AOTRAP') REPID('AOREPID') SYSID('AOSYSID') TIME('AOTIME') DATE('AODATE')'
   say ' '~copies(header~length) 'ALARM('AOALARM') PRTY('AOPRTY') HELD('AOHELD') BROADCAST('AOMSGBC') REFRESH('AOREFRSH') PROMPT('AOPROMPT')'
   say ' '~copies(header~length) 'HMC('AOHMCNM') MSGID('AOMSGID') RXQNM('AORXQNM')'
   say ' '~copies(header~length) 'OBJTYPE('AOOBJTYP') OBJNAME('AOOBJNM') OBJID('AOOBJID')'
   say ' '~copies(header~length) 'ACTION('Action.Data') PARM('Parm.Data')'
   return

Halt:
Syntax:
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

::REQUIRES 'WINSYSTM.CLS'
::REQUIRES "RXREGEXP.CLS"
::REQUIRES 'AOMRS.CLS'
