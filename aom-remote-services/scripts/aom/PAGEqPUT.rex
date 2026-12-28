/*REXX*/
trace i
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)
ProcOption = 2	-- 1 for AOMrs SMS Server, 2 for AOMrsCC

parse arg QueueName TimeOut Message

select
	when ProcOption = 1 then do
		if QueueName = '?' then do
			Registry = .AOMrsRegistry~new
			if Registry~InitCode \= 0 then do
				say 'Initialization of WindowsRegistry Class failed'
				exit
				end
			QueueName = Registry~GetPagingServicesDefault("QueueName")
			end
		else QueueName = translate(GetSettings('RexxQueuePrefix')'SNPP_'QueueName)
		end

	when ProcOption = 2 then do
		QueueName = GetSettings('RexxQueuePrefix')'CC_ALARMS'
		end

	otherwise
	end


Data.1 = Message
MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data., 'SMS')
q. = MyQueue~PullAOMrsQueue(TimeOut, 'A Timeout has occurred !')

if q.AOQLINE.0 > 0 then RESULT = q.AOQRC q.AOQLINE.1
						 else RESULT = q.AOQRC

if TRXid~Mode = 'COMMAND' then do
	say RESULT
	return
	end

return RESULT

::REQUIRES "AOMRS.CLS"
