/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

parse upper arg Token Parm

AO. = GLBVGET(Token)

if AO.TTYPE = 'CMD' then do
	select
		when Token = 'START' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			rc = TRAP("ADD ID("TRXid~Name".ILR) MASK(ILR?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
			rc = TRAP("ADD ID("TRXid~Name".ASA) MASK(ASA?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
			end
		when Token = 'STOP' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			end
		when Token = 'TEST' then do
			AO.TEXT.0 = 1
			AO.TEXT.1 = 'ILR006E COMMON PAGE DATA SET FULL, OVERFLOWING TO PLPA DATA SET'
			AO.OBJNM = 'CPCA PRODA'
			RC = CCqPut("SMS" 30 "ONCALL-MVS" GetSysName(AO.OBJNM) AO.TEXT.1)
			end
		otherwise
		say '+++ Activity' Token 'not supported'
		end
	end

if AO.TTYPE = 'WTO' then do
	if AO.REPID = '' then parse var AO.TEXT.1 MsgId .
						  else parse var AO.TEXT.1 . MsgId .
--   select
--      when MsgId = 'IXC466I' then NOP
--      when MsgId = 'IXC402D' then call IXC402D
--      when MsgId = 'IXC102A' then call IXC102A
--      when MsgId = 'IXC220W' then call IXC220W
--      otherwise
--      end
	
	call CCqPut SMS 30 "ONCALL-MVS" GetSysName(AO.OBJNM) AO.TEXT.1
   end
return



::REQUIRES 'AOMRS.CLS'
