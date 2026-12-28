/* Rexx */
parse upper arg Token Parm

parse source Src
TRXid = .AOMrsTRX~new(Src, '_'Token)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)

AO. = GLBVGET(Token)

select
	when AO.TTYPE = 'CMD' then do
		select
			when Token = 'START' then do
				RC = TRAP("DEL ID("TRXid~Name"*)")
				RC = TRAP("ADD ID("TRXid~Name".IEA213A) MASK(IEA213A DUPLICATE +?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
				end
			when Token = 'STOP' then do
				RC = TRAP("DEL ID("TRXid~Name"*)")
				end
			otherwise
			say '+++ Activity' Token 'not supported'
			end
		end

	when AO.TTYPE = 'WTO' then do
		if AO.REPID = '' then parse var AO.TEXT.1 MsgId .
							  else parse var AO.TEXT.1 . MsgId .
-- IEA213A DUPLICATE VOLUME 'OS390A' FOUND ON DEVICES 1000 AND 2000.
-- IEA213A REPLY DEVICE NUMBER WHICH IS TO REMAIN OFFLINE
		parse var AO.TEXT.1 "IEA213A DUPLICATE VOLUME '" Volume "' FOUND ON DEVICES " Dev1 " AND " Dev2 "."
		Dev = max(Dev1~x2d, Dev2~x2d)~d2x(4)
 		call SendCommand "R 0,"Dev
  	end

	when AO.TTYPE = 'HMC' then do
   	end
   end

return



SendCommand:

	parse arg Command

	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName,,
	                 HMC.CommunityName,,
	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
	                 HMC.ApiTimeOut)
	RC = hmc~initialize
	if AO.OBJTYP = 0 then AO.OBJTYP = hmc~GetObjectType(AO.OBJID)
	if AO.OBJTYP = 6 then do
		RC = hmc~SendOpSysCommand(AO.OBJID, 'N', Command)
		end
	RC = hmc~terminate
		
	return


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'

--::REQUIRES "OREXXOLE.CLS"