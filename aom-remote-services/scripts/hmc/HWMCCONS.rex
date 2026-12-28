/* Rexx

	SCRIPT: HWMCCONS.REX

	Inputs:      Arg(1): Hardware Management Console Name (defined in Registry)

	Outputs:     Event Messages.

*/
numeric digits 12
--signal on novalue

parse arg argHMCName .
parse source Src
--TRXid = .AOMrsTRX~new(Src)
TRXid = .AOMrsTRX~new(Src, '_'argHMCName)
rc = trace(TRXid~TraceOpt)


CRLF = '0D0A'x
mrqStatus = '?'
MsgId = 0


parse source PathPgmName
PathPgmName = word(PathPgmName,3)

say ""
say "AOM Remote Services, HMC Event Manager started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

AOMRS_SemName = left('AOMRS_HMCMgr:' || argHMCName, 63)
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)

RC = SysRequestMutexSem(AOMRS_SemHandle,10000)
if RC \= 0 then do
	say TRXid~Exec 'is already active for console' argHMCName
	call SysSleep 10
	return
	end
	
--signal on error
signal on halt

call InitHMC

HMC. = GetHMCConfig(argHMCName)
say "HMC name  : "HMC.Name
say "Host name : "HMC.HostName
say "Community : "HMC.CommunityName
say ""

hmc = .hwmca~new(HMC.HostName,,
					  HMC.CommunityName,,
					  "HWMCA_EVENT_ALL_EVENTS HWMCA_SNMP_VERSION_2",, /*   HWMCA_TOLERATE_LOST_EVENTS"*/
					  HMC.ApiTimeOut,,
					  "NOTRACE LOG")
say "EventMask : "hmc~EventMask~d2x(8)


retry = 30
do forever
   RC = hmc~initialize
   if RC = HWMCA_DE_NO_ERROR  then leave
   if RC = HWMCA_DE_REQUEST_SEND_ERROR,
    | RC = HWMCA_DE_REQUEST_RECV_ERROR then do
		say 'HwmcaInitialize failed with RC 'RC', retry in 'retry' seconds' 
		end
	else do
		say 'HwmcaInitialize failed with RC 'RC
		call SysSleep 10
		exit
		end
   call SysSleep retry
   end

say "EventMask : "hmc~EventMask~d2x(8)
CONSOLE. = hmc~GetHMC
say "Version   : "CONSOLE.Version
say ""
say 'Retrieving HMC/SE configuration, please wait ...'

RxqPrefix = Getsettings('RexxQueuePrefix')
call CreateQueue RxqPrefix'EVENTS'

OBJNAME. = 'UNKNOWN'
OBJTYPE. = 0
OBJQNAME. = RxqPrefix'EVENTS'
OBJOSNAME. = ''
OBJOWNER. = 0
OBJMUTEX. = ''
X. = 0

AOOBJID = CONSOLE.OBJID
X.AOOBJID = 'CONSOLE'
OBJNAME.AOOBJID = CONSOLE.NAME

CPC. = hmc~GetConfig


-- Create Queues
do x = 1 to CPC.0
	AOOBJID = CPC.x.OBJID
	X.AOOBJID = x
	OBJNAME.AOOBJID = CPC.x.NAME
	OBJTYPE.AOOBJID = CPC.x.TYPE
	do y = 1 to CPC.x.IMAGE.0
		if words(CPC.x.IMAGE.y.NAME) = 1 then CPC.x.IMAGE.y.NAME = CPC.x.IMAGE.y.PNAME CPC.x.IMAGE.y.NAME
		CPC.x.IMAGE.y.QNAME = RxqPrefix"IMAGE_"CPC.x.IMAGE.y.NAME~translate('_',' ')
		call CreateQueue CPC.x.IMAGE.y.QNAME
		AOOBJID = CPC.x.IMAGE.y.OBJID
		X.AOOBJID = x || '.IMAGE.' || y
		OBJNAME.AOOBJID = CPC.x.IMAGE.y.NAME
		OBJTYPE.AOOBJID = CPC.x.IMAGE.y.TYPE
		OBJQNAME.AOOBJID = CPC.x.IMAGE.y.QNAME
		OBJOSNAME.AOOBJID = CPC.x.IMAGE.y.OSNAME
		end
	end

-- Obtain MutexSem for Queues
do x = 1 to CPC.0
	do y = 1 to CPC.x.IMAGE.0
		AOOBJID = CPC.x.IMAGE.y.OBJID
		OBJMUTEX.AOOBJID = SysCreateMutexSem(OBJQNAME.AOOBJID)
		RC = SysRequestMutexSem(OBJMUTEX.AOOBJID,1)
		if RC = 0 | RC = 128 then do
			OBJOWNER.AOOBJID = 1
			call ProcessQueueObtain
			end
		end
	end

say 'Entered WaitEvent ...'

WaitEventRetry = 0

--RC = SysSetPriority('HIGH', 'ABOVE_NORMAL')

DO forever


	OUTPUT. = hmc~WaitEvent(HWMCA_INFINITE_WAIT)
	RC = 'RC'
	RC = OUTPUT.rc

	parse value GetRunTimeOptions(TRXid~Exec, 'TraceSNMP') with . TraceOption
	if TraceOption~translate = 'I' then do
     	say "OUTPUT.RC="RC
      do i = 1 to OUTPUT.0
      	say left("OUTPUT."right(i,2)".TYPE="hmc~TranslateDataType(OUTPUT.i.TYPE),30) "LENGTH=" OUTPUT.i.DATA~length~right(4) "  OUTPUT."right(i,2)".DATA="OUTPUT.i.DATA
      	end
		end

	if RC = HWMCA_DE_NO_ERROR then do

		parse value GetRunTimeOptions(TRXid~Exec, 'TraceOption') with rc TraceOption
		if RC = 0 then do
			RC = trace(TraceOption)
			end

		WaitEventRetry = 0

		AOOBJID = OUTPUT.1.DATA
		
--		if OBJOWNER.AOOBJID = 0 then do
--			-- try to get ownership of mutex semaphore, except for queue EVENTS
--			if OBJQNAME.AOOBJID \= RxqPrefix'EVENTS' then do
--   			RC = SysRequestMutexSem(OBJMUTEX.AOOBJID,1)
--      		if RC = 0 | RC = 128 then do
--      			OBJOWNER.AOOBJID = 1
--      			call ProcessQueueObtain
--   				AOOBJID = OUTPUT.1.DATA
--      			end
--            else iterate
--   			end
--   		end

		mrqStatus = InitMessageRequeue(mrqStatus)

		EventType = OUTPUT.2.DATA

		select
			when EventType = HWMCA_EVENT_MESSAGE                 then call ProcessEventMessage
			when EventType = HWMCA_EVENT_COMMAND_RESPONSE        then call ProcessEventCommandResponse
			when EventType = HWMCA_EVENT_STATUS_CHANGE           then call ProcessStatusChange
			when EventType = HWMCA_EVENT_EXCEPTION_STATE         then call ProcessExceptions
			when EventType = HWMCA_EVENT_HARDWARE_MESSAGE_DELETE then nop
			when EventType = HWMCA_EVENT_ALERT                   then call ProcessAlert
			when EventType = HWMCA_EVENT_ACTIVATE_PROF_CHANGE    then call ProcessProfChange
			when EventType = HWMCA_EVENT_STARTED                 then nop
			when EventType = HWMCA_EVENT_ENDED                   then do; call ProcessEnded; leave; end
			when EventType = HWMCA_EVENT_CREATED                 then call ProcessCreated AOOBJID
			when EventType = HWMCA_EVENT_NAME_CHANGE             then call ProcessNameChange
			when EventType = HWMCA_EVENT_DESTROYED               then call ProcessDestroyed
			when EventType = HWMCA_EVENT_SECURITY_EVENT          then call ProcessEventSecurityEvent
			otherwise
			call ProcessBadEvent
			end
		end

	else do
		call ProcessWaitEventFailure
		call ReleaseMutexSems

		if rc = HWMCA_DE_REQUEST_RECV_ERROR then do 
			WaitEventRetry = WaitEventRetry + 1
			if WaitEventRetry <= 5 then iterate
			end

		leave
		end
	end

RC = SysReleaseMutexSem(AOMRS_SemHandle)
RC = SysCloseMutexSem(AOMRS_SemHandle)

RC = hmc~terminate

if mrqStatus = '1' then mrqStream~close

return



ProcessEventCommandResponse:

	MsgText =  "HWMC0020I  "hmc~TranslateCommand(OUTPUT.4.DATA) "Command completed on" OBJNAME.AOOBJID" ("AOOBJID") RC = "OUTPUT.6.DATA

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	if OUTPUT.6.DATA \= 0 then do
		MSG. = hmc~GetMessageText(OUTPUT.6.DATA)
		do i = 1 to MSG.0
			say copies(' ',MsgHeader~length) MSG.i
			end
		end
 
	call SendToAllQueues

	return


ProcessEventMessage:

	Select
		when OUTPUT.4.DATA = HWMCA_HARDWARE_MESSAGE then do
			call ProcessEventHardwareMessage
			end

		when OUTPUT.4.DATA = HWMCA_OPSYS_MESSAGE then do
   		if OBJOWNER.AOOBJID = 0 then do
   			-- try to get ownership of mutex semaphore, except for queue EVENTS
   			if OBJQNAME.AOOBJID \= RxqPrefix'EVENTS' then do
      			RC = SysRequestMutexSem(OBJMUTEX.AOOBJID,1)
         		if RC = 0 | RC = 128 then do
         			OBJOWNER.AOOBJID = 1
         			call ProcessQueueObtain
         			end
               else return
      			end
      		end
	
			call ProcessEventOpSysMessage
			end

		otherwise
		call ProcessBadEvent 'Undefined HWMCA_EVENT_MESSAGE type'
		end

	return


ProcessStatusChange:

	ns = OUTPUT.4.DATA
	os = OUTPUT.6.DATA

	if ns <> os then do
		MsgText = "HWMC0100I  "OBJNAME.AOOBJID" ("AOOBJID") is changing status from "STATUS.os" to "STATUS.ns

   	AOMSGID  = AOMSGID(0)
   	AOTTYPE  = 'HMC'
   	AOREPID  = ''
   	AODATE   = AOJDATE()
   	AOTIME   = AOTIME()
   	AOHMCNM  = CONSOLE.NAME
   	AOOBJTYP = OBJTYPE.AOOBJID
   	AOOBJNM  = OBJNAME.AOOBJID
   	AOOBJTYP = OBJTYPE.AOOBJID
   	AOALARM  = 0
   	AOPRTY   = 0
   	AOHELD   = 0
   	AOPROMPT = ''
   	AOSYSID  = OBJOSNAME.AOOBJID
   	AOREFRSH = 0
   	AOTEXT.0 = 1
   	AOTEXT   = MsgText || CRLF
   
   	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
   	say MsgHeader || MsgText
   
   	call SendToAllQueues
   	end

	return


ProcessNameChange:

	NewName = OUTPUT.4.DATA
	OldName = OUTPUT.6.DATA

	MsgText = "HWMC0101I  "OBJNAME.AOOBJID" ("AOOBJID") is changing name from "OldName" to "NewName
	
	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return


ProcessAlert:

	AlertData =  OUTPUT.3.DATA
	
	MsgText = "HWMC0200I  An error has occured on "OBJNAME.AOOBJID" ("AOOBJID"), "AlertData AlertData~c2x

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return



ProcessProfChange:

	NewProfile =  OUTPUT.4.DATA
	OldProfile = OUTPUT.6.DATA
	
	MsgText = "HWMC0102I  Activation Profile for "OBJNAME.AOOBJID" ("AOOBJID") changed from "OldProfile" to "NewProfile

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues
	
--	call ProcessOutput
	
	return



ProcessCreated:

	parse arg AOOBJID

	if OBJNAME.AOOBJID = 'UNKNOWN' then do
		call CreateObject AOOBJID
		if OBJNAME.AOOBJID = 'UNKNOWN' then do
			if OUTPUT.0 >= 4 then OBJNAME.AOOBJID = OUTPUT.4.DATA~translate(' ','0A'x)
			end
		end


	MsgText = "HWMC0107I  "OBJNAME.AOOBJID" ("AOOBJID") has been created"

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return


ProcessDestroyed:

	MsgText = "HWMC0108I  "OBJNAME.AOOBJID" ("AOOBJID") has been destroyed"

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	if OBJOWNER.AOOBJID = 1 then do
		RC = SysReleaseMutexSem(OBJMUTEX.AOOBJID)
		OBJOWNER.AOOBJID = 0
		call ProcessQueueRelease
		end

	return


ProcessExceptions:

	state = OUTPUT.4.DATA
	s = OUTPUT.6.DATA

	if state = HWMCA_TRUE then do
		if OBJ.TYPE = HWMCA_CPC_OBJECT then CPC.x.STATERR = HWMCA_TRUE
		if OBJ.TYPE = HWMCA_CPC_IMAGE_OBJECT then CPC.x.CPCIMAGE.y.STATERR = HWMCA_TRUE
		state_text = 'entering'
		MessageId = 'HWMC0201I'
		end

	if state = HWMCA_FALSE then do
		if OBJ.TYPE = HWMCA_CPC_OBJECT then CPC.x.STATERR = HWMCA_FALSE
		if OBJ.TYPE = HWMCA_CPC_IMAGE_OBJECT then	CPC.x.CPCIMAGE.y.STATERR = HWMCA_FALSE
		state_text = 'leaving'
		MessageId = 'HWMC0202I'
		end

	MsgText =  MessageId"  "OBJNAME.AOOBJID" ("AOOBJID") is" state_text "exception state. Current status is" STATUS.s

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return


ProcessEnded:

	MsgText = 'HWMC0011I  Hardware Management Console Application is ending on console' CONSOLE.NAME

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJID  = OUTPUT.1.DATA
	AOOBJNM  = CONSOLE.NAME
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = ''
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return


ProcessEventHardwareMessage:

	MsgText = "HWMC0300I  "OUTPUT.6.DATA" - CPC Image List:" translate(translate(strip(OUTPUT.12.DATA),',',' '),' ','0A'x)

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = OBJOSNAME.AOOBJID
	AOREFRSH = OUTPUT.8.DATA
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues

	return


ProcessEventOpSysMessage:

--	if \EnqObject(AOOBJID) then return
	AOMSGID  = AOMSGID(OUTPUT.8.DATA)
	AOTTYPE  = 'WTO'
	AOREPID  = ''
	AODATE   = insert('.',OUTPUT.10.DATA,4)
	AOTIME   = translate(OUTPUT.12.DATA,':','.')
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = OUTPUT.14.DATA
	AOPRTY   = OUTPUT.16.DATA
	AOHELD   = OUTPUT.18.DATA
	AOPROMPT = OUTPUT.20.DATA
	AOSYSID  = OUTPUT.22.DATA
	AOREFRSH = OUTPUT.24.DATA
	AOTEXT.0 = 0
	AOTEXT   = strip(OUTPUT.6.DATA)

	if \verify(left(AOTEXT,1),'+-*õ') = 1 then do
		AOMSTAT = AOTEXT~left(1)
		AOTEXT = strip(substr(AOTEXT,2),'L')
		end
	else AOMSTAT = " "

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) AOMSTAT
	MsgBuffer    = AOTEXT
	MsgLine = ' '

  /*
	  the message text can come in the form of a MLWTO and is seperated
	  with carriage control newline character. We have to parse the
	  message text variable.
  */

--	do until (pos('0A'x, MsgBuffer) = 0)
	do while MsgBuffer~length > 0
		parse var MsgBuffer MsgLine (CRLF) MsgBuffer
		say MsgHeader||strip(MsgLine)
		MsgHeader = copies(' ',length(MsgHeader))
		AOTEXT.0 = AOTEXT.0 + 1
		ao = AOTEXT.0
		AOTEXT.ao = MsgLine
		end

  	if AOHELD = 1 then do
--		call ProcessOutput					-- trace output.
		parse var AOTEXT WTOR .
		if verify(WTOR,'0123456789','N') = 0 then do
			AOREPID = WTOR
			if AOPROMPT = 'null' | AOPROMPT = '' then AOPROMPT = "R "AOREPID","    -- set AOPROMPT until hwmca api will do it 
			end
		else do
			if AOTEXT.0 > 1 then do
				if AOPROMPT = 'null' | AOPROMPT = '' then do
					ao = AOTEXT.0
					AOPROMPT = AOTEXT.ao    -- set AOPROMPT until hwmca api will do it 
					end
				end
			end
		end

	call SendQueueMsg OBJQNAME.AOOBJID

	return

		
ProcessEventSecurityEvent:

	AOMSGID  = AOMSGID(OUTPUT.8.DATA)
	AOTTYPE  = 'WTO'
	AOREPID  = ''
	AODATE   = insert('.',OUTPUT.10.DATA,4)
	AOTIME   = translate(OUTPUT.12.DATA,':','.')
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOTEXT.0 = 1
	AOTEXT   = strip(OUTPUT.5.DATA) strip(OUTPUT.6.DATA)

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "

	msgs    = AOTEXT
	MsgText = ' '

	call SendQueueMsg OBJQNAME.AOOBJID

	return

		
ProcessWaitEventFailure:

	MsgText = 'HWMC0801E  RxHWMCAWaitEvent failure on' CONSOLE.NAME '('HMC.HostName'), rc =' rc

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJID  = HMC.HostName
	AOOBJNM  = CONSOLE.NAME
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = ''
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues
	return


ProcessBadEvent:

	use arg MsgText
	
	MsgText = "HWMC0802E  "MsgText

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = ''
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	do i = 1 to OUTPUT.0
		AOTEXT.0 = AOTEXT.0 + 1
		l = AOTEXT.0
		MsgHeader = copies(' ',length(MsgHeader))
		MsgText = 'OUTPUT.'i'.TYPE='OUTPUT.i.TYPE'   OUTPUT.'i'.DATA='OUTPUT.i.DATA
		say MsgHeader || MsgText
		AOTEXT = AOTEXT || MsgText || CRLF
		end

	call SendToAllQueues

	return


ProcessOutput:

	say 'OUTPUT.0='OUTPUT.0
	do i = 1 to OUTPUT.0
		say 'OUTPUT.'i'.TYPE='OUTPUT.i.TYPE'   OUTPUT.'i'.DATA="'OUTPUT.i.DATA'"'
		end

	return


ProcessQueueObtain:

	MsgText = 'HWMC0001I  'CONSOLE.NAME' is now owner of 'OBJQNAME.AOOBJID' ('OBJMUTEX.AOOBJID')'

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = ''
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	DumpFile = "C:\Program Files\AOM Remote Services\Logs\HWMCCONS.SYSDUMP."OBJQNAME.AOOBJID".txt"
	call SysFileDelete DumpFile
	call SysDumpVariables DumpFile

	call SendToAllQueues
	return


ProcessQueueRelease:

	MsgText = 'HWMC0002I  'CONSOLE.NAME' has released ownership of 'OBJQNAME.AOOBJID' ('OBJMUTEX.AOOBJID')'

	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = CONSOLE.NAME
	AOOBJNM  = OBJNAME.AOOBJID
	AOOBJTYP = OBJTYPE.AOOBJID
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOPROMPT = ''
	AOSYSID  = ''
	AOREFRSH = 0
	AOTEXT.0 = 1
	AOTEXT   = MsgText || CRLF

	MsgHeader = AODATE AOTIME time() AOMSGID left(AOHMCNM,8) left(word(AOOBJNM,2),8) left(AOSYSID,8) " "
	say MsgHeader || MsgText

	call SendToAllQueues
	return


ReleaseMutexSems:

   do x = 1 to CPC.0
   	do y = 1 to CPC.x.IMAGE.0
   		AOOBJID = CPC.x.IMAGE.y.OBJID
   		if OBJOWNER.AOOBJID = 1 then do
   			RC = SysReleaseMutexSem(OBJMUTEX.AOOBJID)
   			OBJOWNER.AOOBJID = 0
				call ProcessQueueRelease
   			end
   		end
   	end
   return


EnqObject: procedure
	
	use arg MIB
	
	MutexSemHandle = SysCreateMutexSem(MIB)
	RC = SysRequestMutexSem(MutexSemHandle,1)
	if RC = 0 | RC = 128 then return 1
	                     else return 0 


CreateObject:

	parse arg MIB
trace 'I'

   xxx = .hwmca~new(HMC.HostName,,
   					  HMC.CommunityName,,
   					  HWMCA_SNMP_VERSION_2,,
   					  HMC.ApiTimeOut,,
   					  'NOTRACE LOG')
   
   RC = xxx~initialize
   if RC = HWMCA_DE_NO_ERROR  then do
   	CreateObjectType = xxx~GetObjectType(MIB)
   	CreateObjectName = xxx~GetObjectName(MIB)

   	if CreateObjectType = HWMCA_CPC_OBJECT then do
   		CPC.0 = CPC.0 + 1
   		CPC. = xxx~GetCPC(MIB, CPC., CPC.0)
   		x = CPC.0
      	AOOBJID = CPC.x.OBJID
      	X.AOOBJID = x
      	OBJNAME.AOOBJID = CPC.x.NAME
      	OBJTYPE.AOOBJID = CPC.x.TYPE
   		end
   	
   	if CreateObjectType = HWMCA_CPC_IMAGE_OBJECT then do
   		CPCIMAGE. = xxx~GetCPCImage(MIB)
   		-- merge cpcimage to CPC.x.IMAGE.y.---
   		do x = 1 to CPC.0
   			if CPC.x.NAME = CPCIMAGE.1.PNAME then do
               CPC.x.IMAGE.0 = CPC.x.IMAGE.0 + 1
               y = CPC.x.IMAGE.0
					if words(CPCIMAGE.1.NAME) = 1 then CPCIMAGE.1.NAME = CPCIMAGE.1.PNAME CPCIMAGE.1.NAME
					CPC.x.IMAGE.y.QNAME = RxqPrefix"IMAGE_"CPCIMAGE.1.NAME~translate('_',' ')
   				CPC.x.IMAGE.y.TYPE     = CPCIMAGE.1.TYPE
               CPC.x.IMAGE.y.NAME     = CPCIMAGE.1.NAME
               CPC.x.IMAGE.y.OBJID    = CPCIMAGE.1.OBJID
               CPC.x.IMAGE.y.PNAME    = CPCIMAGE.1.PNAME
               CPC.x.IMAGE.y.STATERR  = CPCIMAGE.1.STATERR
               CPC.x.IMAGE.y.STATUS   = CPCIMAGE.1.STATUS
               CPC.x.IMAGE.y.ASTATUS  = CPCIMAGE.1.ASTATUS
               CPC.x.IMAGE.y.ACTPROF  = CPCIMAGE.1.ACTPROF
               CPC.x.IMAGE.y.LACTPROF = CPCIMAGE.1.LACTPROF
               CPC.x.IMAGE.y.WEIGHT   = CPCIMAGE.1.WEIGHT
               CPC.x.IMAGE.y.CAPPED   = CPCIMAGE.1.CAPPED
               CPC.x.IMAGE.y.OSNAME   = CPCIMAGE.1.OSNAME
               CPC.x.IMAGE.y.OSTYPE   = CPCIMAGE.1.OSTYPE
               CPC.x.IMAGE.y.OSLEVEL  = CPCIMAGE.1.OSLEVEL
               CPC.x.IMAGE.y.IMLMODE  = CPCIMAGE.1.IMLMODE
               CPC.x.IMAGE.y.SYSPNAME = CPCIMAGE.1.SYSPNAME

		   		X.AOOBJID = x || '.IMAGE.' || y
         		AOOBJID = CPCIMAGE.1.OBJID
         		OBJNAME.AOOBJID = CPCIMAGE.1.NAME
         		OBJTYPE.AOOBJID = CPCIMAGE.1.TYPE
         		OBJQNAME.AOOBJID = CPCIMAGE.1.QNAME
         		OBJOSNAME.AOOBJID = CPCIMAGE.1.OSNAME

					call CreateQueue CPC.x.IMAGE.y.QNAME

         		OBJMUTEX.AOOBJID = SysCreateMutexSem(OBJQNAME.AOOBJID)
         		RC = SysRequestMutexSem(OBJMUTEX.AOOBJID,1)
         		if RC = 0 | RC = 128 then do
         			OBJOWNER.AOOBJID = 1
         			call ProcessQueueObtain
         			end

   				leave
   				end
   			end
   		end
		xxx~terminate
   	end
trace 'O'

	return



AOMSGID:
	parse arg AOMSGID

	if AOMSGID = 0 then do
		MsgId = MsgId + 1
		AOMSGID = MsgId
		end
	return AOMSGID~right(11,'0')
	
AODATE:
	return substr(date('S'),1,4)'.'right(date('D'),3,'0')

AOTIME:
	return time('L')~left(11)~translate(':','.')


SendToAllQueues: 

--	do o over OBJOWNER.
--		if OBJOWNER.o = 1 then call SendQueueMsg OBJQNAME.o
--		end

	call SendQueueMsg OBJQNAME.
	do q over OBJQNAME.
--		say 'Now writing to Queue' OBJQNAME.q
		call SendQueueMsg OBJQNAME.q
		end
		
	return


SendQueueMsg: 

	HT = '09'x
	parse arg QueueName .

	if OBJQNAME.AOOBJID = RxqPrefix'EVENTS' then do
		if Getsettings('SentToEventsQueue') = 0 then return
		end

	curQueueName = rxqueue("Get")
	if curQueueName \= QueueName then do 
		setQueueName = rxqueue("Set", QueueName)
		curQueueName = rxqueue("Get")
		end
	if curQueueName = QueueName then do
		if QueueName = OBJQNAME.AOOBJID then AOMSGBC = 0
												  else AOMSGBC = 1
		AORXQNM = QueueName
		QueueMsg =     HT ||,
			AORXQNM  || HT ||, 
			AOMSGID  || HT ||, 
			AOTTYPE  || HT ||,
			AOREPID  || HT ||,
			AODATE   || HT ||,
			AOTIME   || HT ||,
			AOHMCNM  || HT ||,
			AOOBJNM  || HT ||,
			AOOBJID  || HT ||,
			AOOBJTYP || HT ||,
			AOALARM  || HT ||,
			AOPRTY   || HT ||,
			AOHELD   || HT ||,
			AOMSGBC  || HT ||,
			AOPROMPT || HT ||,
			AOSYSID  || HT ||,
			AOREFRSH || HT ||,
			AOTEXT.0 || HT ||,
			AOTEXT   || HT
		queue QueueMsg
--		drop AOMSGID AOTTYPE AOREPID AODATE AOTIME AOOBJNM AOOBJID AOALARM AOPRTY AOHELD AOPROMPT AOSYSID AOREFRSH AOTEXT.0 AOTEXT
		end
	else do
		say 'RXQUEUE SET failed for' QueueName 'current Queue is' setQueueName
		end

	if mrqStatus = '1' then mrqStream~lineout(HT || QueueName || QueueMsg)

	return
	
		
InitHMC:

  /* Define the HWMCA_ variables so they're available to this Rexx script  */
  call RxHwmcaDefineVars

  /* Save away the start time.  Note:  this is a very important variable   
	  because it's used to uniquely identify each running HMC Rexx script.  */
  start_time = time()   

	/* initialize STATUS strings for later use   */
	STATUS.HWMCA_STATUS_OPERATING			= 'Operating'
	STATUS.HWMCA_STATUS_NOT_OPERATING	= 'Not Operating'
	STATUS.HWMCA_STATUS_NO_POWER			= 'No Power'
	STATUS.HWMCA_STATUS_NOT_ACTIVATED	= 'Not Activated'
	STATUS.HWMCA_STATUS_EXCEPTIONS		= 'Exceptions'
	STATUS.HWMCA_STATUS_STATUS_CHECK		= 'Status Check'
	STATUS.HWMCA_STATUS_SERVICE			= 'Service'
	STATUS.HWMCA_STATUS_LINKNOTACTIVE	= 'Link Not Active'
	STATUS.HWMCA_STATUS_POWERSAVE			= 'Power Save'
	STATUS.HWMCA_STATUS_SERIOUSALERT		= 'Serious Alert'
	STATUS.HWMCA_STATUS_ALERT				= 'Alert'
	STATUS.HWMCA_STATUS_ENVALERT			= 'Env Alert'
	STATUS.HWMCA_STATUS_SERVICE_REQ		= 'Service Request'

	return


InitMessageRequeue:

	parse arg oldStatus
	parse value GetRunTimeOptions(TRXid~Exec, 'mrqStatus') with rc mrqStatus
	if rc = 0 then do
		select
			when mrqStatus = oldStatus then return mrqStatus
			when mrqStatus = '1' then do
				parse value GetRunTimeOptions(TRXid~Exec, 'mrqFileName') with rc mrqFileName
				if rc = 0 then do
					LogDir = GetSettings('LogDirectory')
					mrqFileName = SysTempFileName(LogDir'\'mrqFileName)
					mrqStream = .stream~new(mrqFileName)~~command('OPEN WRITE APPEND SHARED NOBUFFER')
					end
				end
			when mrqStatus = '0' then do
				if oldStatus = '1' then mrqStream~close
				end
			otherwise
			end
		end
	else mrqStatus = '?'
	
	return mrqStatus


halt:
	say ' HMC console application is terminating. '
	call SysDumpVariables

	RC = hmc~terminate
	exit


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'