/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, SNMP Trap Forwarder started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end


NUMERIC DIGITS 12
CRLF = '0D0A'x
MsgId = time('S')*10000

HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX = '9.10' /* missing after RxHwmcaDefineVars */
call RxHwmcaDefineVars

Globals = "TYPE_SEQUENCE TYPE_INTEGER TYPE_OCTETSTRING TYPE_NULL TYPE_OBJECTID TYPE_IPADDRESS TYPE_COUNTER TYPE_GAUGE TYPE_TIMETICKS"

TYPE_SEQUENCE = HWMCA_TYPE_SEQUENCE~d2c
TYPE_INTEGER = HWMCA_TYPE_INTEGER~d2c
TYPE_OCTETSTRING = HWMCA_TYPE_OCTETSTRING~d2c
TYPE_NULL = HWMCA_TYPE_NULL~d2c
TYPE_OBJECTID = HWMCA_TYPE_OBJECTID~d2c
TYPE_IPADDRESS = HWMCA_TYPE_IPADDRESS~d2c
TYPE_COUNTER = HWMCA_TYPE_COUNTER~d2c
TYPE_GAUGE = HWMCA_TYPE_GAUGE~d2c
TYPE_TIMETICKS = HWMCA_TYPE_TIMETICKS~d2c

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

ruler = ''
do i = 1 to 10
	ruler = ruler || '----+----' || i~right(1)
	end

snmp = .SnmpSocket~new
RC = snmp~bind(162)
if RC = 0 then do
   QueueName = Getsettings('RexxQueuePrefix')'EVENTS'
   call CreateQueue QueueName
   
   curQueueName = rxqueue("Get")
   if curQueueName \= QueueName then do 
   	setQueueName = rxqueue("Set", QueueName)
   	curQueueName = rxqueue("Get")
   	end
   
   if curQueueName \= QueueName then do
   	say 'RXQUEUE SET failed for' QueueName 'current Queue is' curQueueName
     	call SysSleep(10)
     	exit
      end
   
   
   do forever
   	snmp. = ParseSNMP(snmp~receive)
   
   	if snmp.!pdutype = '04' then do
   		call ProcessTrap
   		iterate
   		end

		call ProcessOtherPDU
   	end
	end
return


ProcessOtherPDU:   	

  	call PrintSNMPdata snmp.

	select
		when snmp.!pdutype = '07' then do
   		say 'SNMP V2 PDU'
   		snmp. = ParseElement(snmp.)
   		say 'Request ID = ' snmp.!tvalue '(0x'snmp.value')'
   
   		snmp. = ParseElement(snmp.)
   		say 'Error status = ' snmp.!tvalue

   		snmp. = ParseElement(snmp.)
   		say 'Error index = ' snmp.!tvalue
   		end
   	otherwise
   	end

--	indent = ''
--	do until (snmp.!offset > snmp.!datalength)
--		snmp. = ParseElement(snmp.)
--		call PrintElementData snmp. indent
--		end
	call PrintData snmp.

	return
	

ProcessTrap:   	

	AORXQNM  = QueueName
	AOMSGID  = AOMSGID(0)
	AOTTYPE  = 'HMC'
	AOREPID  = ''
	AODATE   = AOJDATE()
	AOTIME   = AOTIME()
	AOHMCNM  = ''
	AOOBJNM  = ''
	AOOBJID  = ''
	AOOBJTYP = 0
	AOALARM  = 0
	AOPRTY   = 0
	AOHELD   = 0
	AOMSGBC  = 0
	AOPROMPT = ''
	AOSYSID  = 'SNMP'
	AOREFRSH = 0

	Generic. = 'n/a'
	Generic.0 = 'coldStart'
	Generic.1 = 'warmStart'
	Generic.2 = 'linkDown'
	Generic.3 = 'linkUp'
	Generic.4 = 'authenticationFailure'
	Generic.5 = 'egpNeighborLoss'
	Generic.6 = 'enterpriseSpecific'

	MsgHeader = AODATE AOTIME time() AOMSGID /*left(AOOBJID,8)*/

	if snmp.!generic = 6 then do
		if snmp.!enterprise'.' = HWMCA_OBJECT_PREFIX then do
			
      	do until (snmp.!type = TYPE_OBJECTID | snmp.!offset > snmp.!datalength)
      		snmp. = ParseElement(snmp.)
      		end
      	AOOBJID  = snmp.!tvalue
      	snmp. = ParseElement(snmp.)
      
			AOHMCNM  = snmp.!community
			call ProcessHWMCA
			return
			end
		end

	g = snmp.!generic
	MsgText = "HWMC04"g~right(2,'0')"I  SNMP trap("Generic.g,
	                              || ") community("snmp.!community,
	                             || ") enterprise("snmp.!enterprise,
	                              || ") agentaddr("snmp.!agentaddr")"
	say MsgHeader MsgText

	call PrintData snmp.
--	call PrintSNMPdata snmp.

	AOOBJNM = 'n/a'
	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF

 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessHWMCA:
	
	select
--   	when snmp.!specific = HWMCA_EVENT_COMMAND_RESPONSE        then call ProcessEventCommandResponse
		when match(snmp.!specific, 4, HWMCA_EVENT_MESSAGE)						 then call ProcessEventMessage
   	when match(snmp.!specific, 4, HWMCA_EVENT_STATUS_CHANGE) 			 then call ProcessStatusChange
   	when match(snmp.!specific, 4, HWMCA_EVENT_NAME_CHANGE) 				 then call ProcessNameChange
   	when match(snmp.!specific, 4, HWMCA_EVENT_ACTIVATE_PROF_CHANGE)	 then call ProcessProfileChange
   	when match(snmp.!specific, 4, HWMCA_EVENT_CREATED)                 then call ProcessCreated
   	when match(snmp.!specific, 4, HWMCA_EVENT_DESTROYED)               then call ProcessDestroyed
   	when match(snmp.!specific, 4, HWMCA_EVENT_EXCEPTION_STATE)         then call ProcessExceptionState
		when match(snmp.!specific, 4, HWMCA_EVENT_ENDED)                   then call ProcessEnded
   	when match(snmp.!specific, 4, HWMCA_EVENT_HARDWARE_MESSAGE_DELETE) then call ProcessHardwareMessageDelete
		when match(snmp.!specific, 4, HWMCA_EVENT_STARTED)                 then call ProcessStarted
   	when match(snmp.!specific, 4, HWMCA_EVENT_ALERT)                   then call ProcessAlert
		when match(snmp.!specific, 4, HWMCA_EVENT_SECURITY_EVENT)			 then call ProcessSecurityEvent
		otherwise
		say
		say "Unsupported snmp.!specific = "snmp.!specific ", '"snmp.!specific~d2x"'x"
     	call PrintSNMPdata snmp.
--		indent = ''
--		do until (snmp.!offset > snmp.!datalength)
--			snmp. = ParseElement(snmp.)
--			call PrintElementData snmp.
--			end
		call PrintData snmp.
		end
	return

match:
	parse arg arg1, arg2, arg3
	return arg1~d2x(arg2)~bitand(arg3~d2x(arg2)) = arg3~d2x(arg2)
	
ProcessEventCommandResponse:

	void     = GetSequence('*', HWMCA_EVENT_TIMESTAMP_SUFFIX)
	AOTEXT   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_EVENT_TEXT_SUFFIX)
	AOHMCNM  = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_COMMAND_OBJECT_ID_SUFFIX)
	
	if AOOBJNM = '' then AOOBJNM = 'n/a'

	AOTEXT.0 = 1
	AOTEXT = AOTEXT || CRLF
	
 	call SendQueueMsg RXQ_AOMRS_EVENTS
	return


ProcessEventMessage:

	MsgType = GetSequence('*', HWMCA_MESSAGE_TYPE_SUFFIX)

	select
		when MsgType = 1 then call ProcessEventHardwareMessage
		when MsgType = 2 then call ProcessEventOpSysMessage
		otherwise
		end
	
	return


ProcessEventHardwareMessage:

	msg       = GetSequence('*', HWMCA_MESSAGE_TEXT_SUFFIX)
	AOREFRSH  = GetSequence('*', HWMCA_MESSAGE_REFRESH_SUFFIX)
	TimeStamp = GetSequence('*', HWMCA_MESSAGE_TIMESTAMP)
	ImageList = GetSequence('*', HWMCA_MESSAGE_IMAGE_LIST)~strip~translate(',',' ')~translate(' ','0A'x)
	AOOBJNM   = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
	
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	MsgText = "HWMC0300I  "msg" - CPC Image List:" ImageList
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF

 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessEventOpSysMessage:

	AOTEXT   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_TEXT_SUFFIX)
	AOMSGID  = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_MSG_ID_SUFFIX)
	AODATE   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_DATE_SUFFIX)~insert('.',4)
	AOTIME   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_TIME_SUFFIX)~translate(':','.')
	AOALARM  = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_ALARM_SUFFIX)~c2d
	AOPRTY   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_PRIORITY_SUFFIX)~c2d
	AOHELD   = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_HELD_SUFFIX)~c2d
	AOPROMPT = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_PROMPT_TEXT_SUFFIX)
	AOSYSID  = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_OSNAME_TEXT_SUFFIX)
	AOREFRSH = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_MESSAGE_REFRESH_SUFFIX)
	AOOBJNM  = GetSequence(HWMCA_CPC_IMAGE_ID, HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
	
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	msgs    = AOTEXT
	AOTEXT.0 = 0
	do until (pos('0A'x,msgs) = 0)
		parse var msgs msg (CRLF) msgs
		AOTEXT.0 = AOTEXT.0 + 1
		say MsgHeader msg
		if AOTEXT.0 = 1 then MsgHeader = ' '~copies(MsgHeader~length)
		end

 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessStatusChange:

	NewStatus = GetSequence('*', HWMCA_STATUS_SUFFIX)
	OldStatus = GetSequence('*', HWMCA_STATUS_SUFFIX)
	AOOBJNM   = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
	
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	MsgText   = "HWMC0100I  "AOOBJNM" ("AOOBJID") is changing status from "STATUS.OldStatus" to "STATUS.NewStatus
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessNameChange:

	NewName = GetSequence('*', HWMCA_NAME_SUFFIX)
	OldName = GetSequence('*', HWMCA_NAME_SUFFIX)
	AOOBJNM = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	MsgText   = "HWMC0101I  "AOOBJNM" ("AOOBJID") is changing name from "OldName" to "NewName
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessProfileChange:

	NewProfile = GetSequence('*', HWMCA_ACTIVATION_PROFILE_SUFFIX)
	OldProfile = GetSequence('*', HWMCA_ACTIVATION_PROFILE_SUFFIX)
	AOOBJNM = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	AOTEXT.0 = 1
	AOTEXT   = "HWMC0102I  Activation Profile for "AOOBJNM" ("AOOBJID") changed from "OldProfile" to "NewProfile || CRLF
	
	say MsgHeader AOTEXT
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessCreated:

	AOOBJNM = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	MsgText   = "HWMC0107I  "AOOBJNM" ("AOOBJID") has been created"
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessDestroyed:

	AOOBJNM = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
	MsgHeader = MsgHeader left(AOOBJNM,17)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'

	MsgText   = "HWMC0108I  "AOOBJNM" ("AOOBJID") has been destroyed"
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF

	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessExceptionState:

	StatusError = GetSequence('*', HWMCA_STATUS_ERROR_SUFFIX)
	Status  = GetSequence('*', HWMCA_STATUS_SUFFIX)
	AOOBJNM = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	if StatusError = HWMCA_TRUE then do
		state_text = 'entering'
		MessageId = 'HWMC0201I'
		end
	else do
		state_text = 'leaving'
		MessageId = 'HWMC0202I'
		end

	MsgText =  MessageId"  "AOOBJNM" ("AOOBJID") is "state_text" exception state. Current status is" STATUS.Status
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessEnded:

	AOOBJNM  = snmp.!community
	AOOBJID  = snmp.!enterprise
	MsgHeader = MsgHeader left(AOOBJNM,17)
	
	MsgText   = 'HWMC0011I  Hardware Management Console Application is ending on console' AOHMCNM
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF

 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessHardwareMessageDelete:

	type      = GetSequence('*', HWMCA_MESSAGE_TYPE_SUFFIX)
	msg       = GetSequence('*', HWMCA_MESSAGE_TEXT_SUFFIX)
	AOREFRSH  = GetSequence('*', HWMCA_MESSAGE_REFRESH_SUFFIX)
	TimeStamp = GetSequence('*', HWMCA_MESSAGE_TIMESTAMP)
	ImageList = GetSequence('*', HWMCA_MESSAGE_IMAGE_LIST)~strip~translate(',',' ')~translate(' ','0A'x)
	
	MsgHeader = MsgHeader left(AOOBJNM,17)
	MsgText = "HWMC0301I  Message deleted: "msg TimeStamp" - CPC Image List:" ImageList
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessStarted:

	AOOBJNM  = snmp.!community
	AOOBJID  = snmp.enterprise
	MsgHeader = MsgHeader left(AOOBJNM,17)

	MsgText   = 'HWMC0010I  Hardware Management Console Application is starting on console' AOHMCNM
	say MsgHeader MsgText

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
 	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessAlert:

	AlertData = GetSequence('*', HWMCA_ALERT_SUFFIX)
	AOOBJNM   = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

   x = AlertData~c2x
   AlertData = AlertData~translate(copies('_', 32) || xrange('20'x, 'ff'x))
   x1 = ''
   x2 = ''
   do xi = 1 to x~length by 2
   	x1 = x1 || x~substr(xi,1)
   	x2 = x2 || x~substr(xi+1,1)
   	end

	MsgText   = "HWMC0200I  An error has occured on "AOOBJNM" ("AOOBJID"), "AlertData
	say MsgHeader MsgText
	say MsgHeader AlertData
	say MsgHeader x1
	say MsgHeader x2

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


ProcessSecurityEvent:

	MsgText   = GetSequence('*', HWMCA_EVENT_TIMESTAMP_SUFFIX)
	MsgText   = MsgText GetSequence('*', HWMCA_EVENT_TEXT_SUFFIX)
	AOOBJNM   = GetSequence('*', HWMCA_NAME_SUFFIX)~strip~translate(',',' ')~translate(' ','0A'x)
		
	if AOOBJNM = '' then AOOBJNM = 'n/a'
	MsgHeader = MsgHeader left(AOOBJNM,17)

	AOTEXT.0 = 1
	AOTEXT = MsgText || CRLF
	
	call SendQueueMsg RXQ_AOMRS_EVENTS

	return


SendQueueMsg: 

	HT = '09'x
	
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

	return


ParseSNMP:

	use arg snmpData
	
	snmp. = ''
	
	snmp.!data = snmpData
	snmp.!datalength = snmp.!data~length
	snmp.!offset = 1
	snmp.!length = 0

	snmp. = ParseElement(snmp.)

	snmp. = ParseElement(snmp.)
	snmp.!version = snmp.!tvalue

	snmp. = ParseElement(snmp.)
	snmp.!community = snmp.!tvalue

	snmp. = ParseElement(snmp.)
	snmp.!pdutype = snmp.!type~bitand('0F'x)~c2d

	if snmp.!pdutype = '04' then do
		snmp. = ParseElement(snmp.)
		snmp.!enterprise = snmp.!tvalue

		snmp. = ParseElement(snmp.)
		snmp.!agentaddr = snmp.!tvalue

		snmp. = ParseElement(snmp.)
		snmp.!generic = snmp.!tvalue

		snmp. = ParseElement(snmp.)
		snmp.!specific = snmp.!tvalue

		snmp. = ParseElement(snmp.)
		snmp.!timetick = snmp.!tvalue
		end

	return snmp.



ParseElement:

	TRAPPDU     = 'A4'x
	SNMPV2PDU   = 'A7'x

	use arg snmp.

	if snmp.!offset > snmp.!datalength then do
		snmp.!start = snmp.!offset
		snmp.!length = 0
		snmp.!type = ''
		snmp.!value = ''
		snmp.!tvalue = ''
		return snmp.
		end

 	snmp.!type = snmp.!data~substr(snmp.!offset,1)
	snmp.!offset = snmp.!offset + 1

	l = snmp.!data~substr(snmp.!offset,1)
	if l~bitand('80'x) = '80'x then do
		ll = l~bitand('7f'x)~c2d
		l = snmp.!data~substr(snmp.!offset+1,ll)
		snmp.!offset = snmp.!offset + ll
		end
	snmp.!offset = snmp.!offset + 1
   
	snmp.!length = l~c2d
	snmp.!value = snmp.!data~substr(snmp.!offset,snmp.!length)
	snmp.!start = snmp.!offset

	select
		when snmp.!type = TYPE_INTEGER then do
			snmp.!tvalue = snmp.!value~c2d
			end
		when snmp.!type = TYPE_OCTETSTRING then do
			snmp.!tvalue = snmp.!value~strip('T','00'x)
			end
		when snmp.!type = TYPE_OBJECTID then do
			snmp.!tvalue = c2MIB(snmp.!value)
			end
		when snmp.!type = TYPE_IPADDRESS then do
			ABCD  = c2x(snmp.!value)
			A = ABCD~substr(1,2)~x2d
			B = ABCD~substr(3,2)~x2d
			C = ABCD~substr(5,2)~x2d
			D = ABCD~substr(7,2)~x2d
			snmp.!tvalue  = space(A B C D,1,'.')
			end
		when snmp.!type = TYPE_COUNTER then do
			snmp.!tvalue = snmp.!value
			end
		when snmp.!type = TYPE_GAUGE then do
			snmp.!tvalue = snmp.!value
			end
		when snmp.!type = TYPE_TIMETICKS then do
			snmp.!tvalue = snmp.!value~c2d
			end
		otherwise
		snmp.!tvalue = snmp.!value
		end

	select
		when snmp.!type = TYPE_SEQUENCE then nop
		when snmp.!type = TRAPPDU then nop
		when snmp.!type = SNMPV2PDU then nop
		otherwise
		snmp.!offset = snmp.!offset + snmp.!length
		end

	return snmp.
	

GetSequence:

	use arg Prefix, Attribute 
	
	do until (snmp.!type = TYPE_OBJECTID | snmp.!offset > snmp.!datalength)
		snmp. = ParseElement(snmp.)
		end

	if snmp.!length \= 0 then do

		MIB = snmp.!tvalue~translate(' ', '.')~reverse
		do i = 1 to 2
			if MIB~word(1) > 128 then MIB = MIB~subword(2)
			end
	   MIBattribute = MIB~subword(1,2)~translate('.', ' ')~reverse
	   MIBprefix = MIB~subword(3)~translate('.', ' ')~reverse
		
   	if (Prefix = '*' | MIBprefix = Prefix),
   	 & (Attribute = '*' | MIBattribute = Attribute) then do
   		snmp. = ParseElement(snmp.)
   		end
   
   	else do
   		say 'Sequence error in SNMP record'
   		say 'Prefix    = 'Prefix
   		say 'Attribute = 'Attribute
   		say 'ObjectId  = 'snmp.!tvalue
   		say 'MIB prefix = 'MIBprefix'   attribute = 'MIBattribute
   		say
   		call PrintSNMPdata snmp.
--			indent = ''
--   		do until (snmp.!offset > snmp.!datalength)
--   			snmp. = ParseElement(snmp.)
--   			call PrintElementData snmp.
--   			end
			call PrintData snmp.
   		snmp.!offset = snmp.!datalength + 1
   		snmp.!length = 0
   		snmp.!value = ''
   		snmp.!tvalue = ''
   		snmp.!type = ''
   		end
   	end

	return snmp.!tvalue
	
	

PrintSNMPdata:
	
	use arg snmp.

	do while ruler~length < snmp.!datalength
		ruler = ruler || ruler
		end
		
	say
	say ruler~left(snmp.!datalength)
	x = snmp.!data~c2x
	x1 = ''
	x2 = ''
	do xi = 1 to x~length by 2
		x1 = x1 || x~substr(xi,1)
		x2 = x2 || x~substr(xi+1,1)
		end
	say snmp.!data~translate(copies('_', 32) || xrange('20'x, 'ff'x))
	say x1
	say x2
	say 'snmp.!length     = 'snmp.!data~length
	say 'snmp.!version    = 'snmp.!version
	say 'snmp.!community  = 'snmp.!community
	say 'snmp.!pdutype    = 'snmp.!pdutype         	
   if snmp.!pdutype = '04'x then do
   	say 'snmp.!enterprise = 'snmp.!enterprise
   	say 'snmp.!agentaddr  = 'snmp.!agentaddr
   	say 'snmp.!generic    = 'snmp.!generic
   	say 'snmp.!specific   = 'snmp.!specific
   	say 'snmp.!timetick   = 'snmp.!timetick
   	end
   say ' '
	
	return
	


PrintElementData:
	
	use arg snmp.
	
   say
   say 'snmp.!type       = 'snmp.!type~c2x
   say 'snmp.!start      = 'snmp.!start
   say 'snmp.!length     = 'snmp.!length
   x = snmp.!value~c2x
   x1 = ''
   x2 = ''
   do xi = 1 to x~length by 2
   	x1 = x1 || x~substr(xi,1)
   	x2 = x2 || x~substr(xi+1,1)
   	end
   say 'snmp.!value      = 'snmp.!value~translate(copies('_', 32) || xrange('20'x, 'ff'x))
   say '                   'x1
   say '                   'x2
   say 'snmp.!tvalue     = 'snmp.!tvalue~translate(copies('_', 32) || xrange('20'x, 'ff'x))

	return


PrintData: procedure expose (Globals) GLB.
	
	use arg snmp.

	s = 1
	seq.s = snmp.!datalength
	seq.0 = s
	
  	do until (snmp.!offset > snmp.!datalength)
  		snmp. = ParseElement(snmp.)

		if snmp.!start > seq.s then do
			s = s-1
			seq.0 = s
			end
			
  		indent = copies(' ', s*2-2)

   	select
   		when snmp.!type = TYPE_SEQUENCE then do
   			say indent'SNMP: Sequence'
        		s = seq.0 +1
        		seq.s = snmp.!start + snmp.!length
        		seq.0 = s
        		indent = copies(' ', s*2-2)
   			end
   		when snmp.!type = TYPE_INTEGER then do
   			say indent'SNMP: Integer Value =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_OCTETSTRING then do
   			say indent'SNMP: String Value =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_NULL then do
   			say indent'SNMP: NULL Value'
   			end
   		when snmp.!type = TYPE_OBJECTID then do
   			say indent'SNMP: OID =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_IPADDRESS then do
   			say indent'SNMP: IP Address =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_COUNTER then do
   			say indent'SNMP: Counter Value =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_GAUGE then do
   			say indent'SNMP: Gauge Value =' snmp.!tvalue
   			end
   		when snmp.!type = TYPE_TIMETICKS then do
   			say indent'SNMP: Time Ticks Value =' snmp.!tvalue
   			end
   		otherwise
   		call PrintElementData snmp.
   		end
  		end

	return



AOMSGID:
	parse arg AOMSGID

	if AOMSGID = 0 then do
		MsgId = MsgId + 1
		AOMSGID = MsgId
		end
	return AOMSGID~right(11,'0')



::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'




::CLASS SnmpSocket
::METHOD defaultname		ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD init
	expose GLB.

	self~defaultname = 'The SnmpSocket class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then do
		GLB.TraceOpt = TraceOption
		RC = trace(GLB.TraceOpt)
		end
	GLB.notClosed = 1

	if arg() = 1 then do                 /* Socket exists; accept descriptor  */
		GLB.SockDesc = arg(1)             /* Simply reuse this socket          */
		end
	else do
		return self~socket
		end


::METHOD socket
	expose GLB.
	RC = trace(GLB.TraceOpt)

	domain = "AF_INET"
	type = "SOCK_DGRAM"
	protocol = "IPPROTO_UDP"

	-- Create a specific socket          
	GLB.SockDesc = SockSocket(domain, type, protocol)
	if GLB.SockDesc = -1 then do
		-- Failed to create socket           */
		SockPSock_Errno("SockSocket" errno)
		return -1
		end 
	else do
		-- Socket successfully created
		return 0
		end


::METHOD bind                          /* Bind local name (port) to socket  */
	
	expose GLB. 
	RC = trace(GLB.TraceOpt)

	use arg port

	server.!family = "AF_INET"           /* Default domain                    */ 
	server.!port = port                  /* Local name (port)                 */ 
	server.!addr = "INADDR_ANY"          /* Accept any client address         */

	RC = SockBind(GLB.SockDesc, "server.!")
	if RC = -1 then do
		SockPSock_Errno("SockBind" errno)
		return -1
		end
	else do
		return 0
		end


::METHOD receive UNGUARDED
	expose GLB.
	RC = trace(GLB.TraceOpt)
  
	rc = SockRecv(GLB.SockDesc, "packet", 32767)
	if rc > 0 then do
		return packet
		end
	else do
		self~close                         /* and close it                      */
		end
	return rc


::METHOD Close UNGUARDED               /* Recycle the socket resource       */   
	expose GLB.
	RC = trace(GLB.TraceOpt)
  
	if GLB.notClosed then do 
		GLB.notClosed = 0                      /* Set its status closed             */ 
		rc = SockSoClose(GLB.SockDesc)
		if rc = -1 then do                 /* Problem with closing socket       */
			SockPSock_Errno("SockSoClose" errno) 
			return -1
			end
		if value('tcpDebug',, 'ENVIRONMENT')~translate = 'YES' then do
			say self~string "closed"
			end
		end
	return 0
