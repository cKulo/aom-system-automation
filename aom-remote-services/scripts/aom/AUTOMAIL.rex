/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)

parse upper arg Token Parm

AO. = GLBVGET(Token)

if AO.TTYPE = 'CMD' then do
	select
		when Token = 'START' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			rc = TRAP("ADD ID("TRXid~Name".CBR) MASK(CBR[:DIGIT:]{4}E ?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
			rc = TRAP("ADD ID("TRXid~Name".IEF404I) MASK(IEF404I ?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
			end
		when Token = 'STOP' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			end
		when Token = 'TEST' then do
			end
		otherwise
		say '+++ Activity' Token 'not supported'
		end
	end

if AO.TTYPE = 'HMC' then do
  end

if AO.TTYPE = 'WTO' then do
	if AO.REPID = '' then parse var AO.TEXT.1 MsgId .
						  else parse var AO.TEXT.1 . MsgId .

	Data.1 = "send to(christian.kulovits@austrian.com) from("GetSettings('AOMrsInstance')"@austrian.com) subject('("AO.HMCNM") "AO.TEXT.1"') DATA('"AO.TEXT.1"')"
	QueueName = GetSettings('RexxQueuePrefix')'SMTP'
	MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data.)
	q. = MyQueue~PullAOMrsQueue(30, 'Message has been queued, no confirmation received !')

	do i = 1 to q.AOQLINE.0
		say q.AOQLINE.1
		end
	end

return


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'