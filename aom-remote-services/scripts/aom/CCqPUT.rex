/*REXX*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)  -- Start of CCqPUT

parse arg Command TimeOut Message

QueueName = GetSettings('RexxQueuePrefix')'CC'

Data.1 = Message
MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data., Command)
q. = MyQueue~PullAOMrsQueue(TimeOut, 'A Timeout has occurred !')

RESULT = q.AOQRC
if Command = 'SMS' then do
	if q.AOQLINE.0 > 0 then RESULT = RESULT q.AOQLINE.1
	end
else do
	dlm = '1E'x   -- RS Record Seperator
	RESULT = RESULT q.AOQLINE.0 dlm
	do i = 1 to q.AOQLINE.0
		RESULT = RESULT || q.AOQLINE.i || dlm
		end
	end

if TRXid~Mode = 'COMMAND' then do
	say RESULT
	return
	end

return RESULT  -- End of CCqPUT

::REQUIRES "AOMRS.CLS"
