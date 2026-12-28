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
			rc = TRAP("ADD ID("TRXid~Name".IEA101A) MASK(IEA101A +?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
			rc = TRAP("ADD ID("TRXid~Name".IEE389I) MASK(IEE389I MVS COMMAND PROCESSING AVAILABLE?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
			rc = TRAP("ADD ID("TRXid~Name".IEA007I) MASK(IEA007I STATIC SYSTEM SYMBOL VALUES?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
--IEA338A INVALID SYSP PARM - RESPECIFY SYSP OR PRESS ENTER TO CANCEL
			end
		when Token = 'STOP' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			end
		when Token = 'TEST' then do
			AO.OBJNM = 'R3B'
			AO.HMCNM = 'CPCB'
			AO.OBJID = 'R3B'
			call IEE389I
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
   select
      when MsgId = 'IEA101A' then call IEA101A
      when MsgId = 'IEE389I' then call IEE389I
      when MsgId = 'IEA007I' then call IEA007I
      otherwise
      end
   end
return


IEA007I:
--	IEA007I STATIC SYSTEM SYMBOL VALUES

   SysName = GetSysName(AO.OBJNM)
	do i = 2 to AO.TEXT.0
   	parse var AO.TEXT.i VarName . '"' VarValue '"' .
   	VarName = strip(VarName)
   	RC = shrvput(SysName, VarName, VarValue)
   	end

	return


IEA101A:
--	IEA101A SPECIFY SYSTEM PARAMETERS FOR z/OS 01.01.00 JBB7713

   SysName = GetSysName(AO.OBJNM)
	parse value shrvget(SysName, 'SysParm') with rc SysParm
   if RC = 1 then do
   	HMC. = GetHMCConfig(AO.HMCNM)
   	hmc = .hwmca~new(HMC.HostName,,
   	                 HMC.CommunityName,,
   	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
   	                 HMC.ApiTimeOut)
   	RC = hmc~initialize
   	RC = hmc~SendOpSysCommand(AO.OBJID, 'N', AO.PROMPT || SysParm)
   	RC = hmc~terminate
   	end

	return
	

IEE389I:
--	IEE389I MVS COMMAND PROCESSING AVAILABLE

	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName,,
	                 HMC.CommunityName,,
	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
	                 HMC.ApiTimeOut)
	RC = hmc~initialize
--	RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'V CN(*),ACTIVATE')
--	RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'V CN(*),ROUT=ALL,UD=Y,MSCOPE=*')
	RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'D SYMBOLS')
	RC = hmc~terminate
	return


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'