/*REXX*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, SMS"
say "(c) Copyright 2002, Christian Kulovits"
say ""

mParm = .Parse~new

mParm~syntax("")
mParm~syntax("  Use this command to send a text message to a mobile phone")
mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("    SMS  phone-number  message-text")
mParm~syntax("")
--mParm~ident("PHONE first(ANY) other(NUM) prompt('Phone Number') help('Phone number of mobile phone to which the text message is send')")
mParm~ident("PHONE first(ANY) other(ANY) prompt('Phone Number') help('Phone number of mobile phone to which the text message is send')")
mParm~posit("TEXT QSTRING ASIS prompt('Message text') help('Message text to be sent to the mobile phone')")
mParm~endp

PDL. = mParm~parse(arg(1), 'NOTRACE PROMPT MSG HELP')

select
	when PDL.SYNTAX = 0 then do
		say 'Command accepted, please wait ...'
		end
	when PDL.SYNTAX = 4 then do
		-- ? entered 
		return
		end
	otherwise
	say 'Parse ended with return code' PDL.SYNTAX
	do i = 1 to PDL.MSG.0
		say PDL.MSG.i
		end
	return
	end

--mParm~PrintPDL
--exit

MyQueue = .AOMrsQueue~new(TRXid,)

Number = PDL.PHONE.DATA.1 
Message = PDL.TEXT.DATA.1

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'Initialization of WindowsRegistry Class failed'
	exit
	end
--QueueName = Registry~GetPagingServicesDefault("QueueName")
QueueName = GetSettings('RexxQueuePrefix')'CC'

Data.1 = Number Message
MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data., 'SMS')
q. = MyQueue~PullAOMrsQueue(30, 'Message has been queued, no confirmation received !')

do i = 1 to q.AOQLINE.0
	say q.AOQLINE.1
	end

return

::REQUIRES "AOMRS.CLS"
::REQUIRES 'PARSE.CLS'
