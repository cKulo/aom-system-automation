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
			rc = TRAP("ADD ID("TRXid~Name".IXC) MASK(IXC?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
			end
		when Token = 'STOP' then do
			rc = TRAP("DEL ID("TRXid~Name"*)")
			end
		when Token = 'RESETCLEAR' then do
			call ResetClear Parm
			end
		when Token = 'TEST' then do
			AO.TEXT = 'IXC102A XCF IS WAITING FOR SYSTEM SY3 DEACTIVATION. REPLY DOWN WHEN MVS ON SY3 HAS BEEN SYSTEM RESET'
			AO.REPID = '0815'
			AO.OBJID = 'CPCA PRODA'
			call IXC102A
			end
		when Token = 'TEST2' then do
			AO.TTYPE ='HMC'
			Token = 'REPLYDOWN'
			Parm = '0815 CPCA PRODA'
			end

		when Token = 'TEST3' then do
			AO.TEXT = 'IXC220W XCF IS UNABLE TO CONTINUE: WAIT STATE CODE: 0A2 REASON CODE:'
			AO.HMCNM = "CPCB"
			AO.OBJNM = "CPCB TESTB"
			AO.OBJID = "1.3.6.1.4.1.2.6.42.2.0.1809182415"
			call IXC220W
			end
		otherwise
		say '+++ Activity' Token 'not supported'
		end
	end

if AO.TTYPE = 'HMC' then do
	parse var AO.TEXT.1 MsgId .

	select
		when Token = 'REPLYDOWN' then do
--			rc = TRAP("DEL ID("TRXid~Name"*)")
			HMC. = GetHMCConfig(AO.HMCNM)
			hmc = .hwmca~new(HMC.HostName, HMC.CommunityName, 'HWMCA_EVENT_COMMAND_RESPONSE', HMC.ApiTimeOut)
			rc = hmc~initialize
			parse var Parm ReplyId ObjectId
			rc = hmc~SendOpSysCommand(ObjectId, 'Y', 'R 'ReplyId',DOWN')
			rc = hmc~terminate
			end
      when MsgId = 'HWMC020IXC466I' then NOP
		otherwise
		say '+++ Activity' Token 'not supported'
		end
   end

if AO.TTYPE = 'WTO' then do
	if AO.REPID = '' then parse var AO.TEXT.1 MsgId .
						  else parse var AO.TEXT.1 . MsgId .
   select
      when MsgId = 'IXC466I' then NOP
      when MsgId = 'IXC402D' then call IXC402D
      when MsgId = 'IXC102A' then call IXC102A
      when MsgId = 'IXC220W' then call IXC220W
      otherwise
      end
   end
return


IXC402D:

-- 71 IXC402D SY3 LAST OPERATIVE AT 22:29:58. REPLY DOWN AFTER SYSTEM RESET, OR INTERVAL=SSSSS TO SET A REPROMPT TIME.

	parse var AO.TEXT.1 . . SysName .
	
	if SysName = 'SY3' then do
		HMC. = GetHMCConfig(AO.HMCNM)
		hmc = .hwmca~new(HMC.HostName, HMC.CommunityName, 'HWMCA_EVENT_COMMAND_RESPONSE', HMC.ApiTimeOut)
		rc = hmc~initialize
		ObjectId = hmc~GetObjectId(SysName, 'HWMCA_CPC_IMAGE_OBJECT', 'CPCA')
		if ObjectId \= 0 then do
			rc = hmc~ResetClearCommand(ObjectId, 'Y')
			rc = hmc~SendOpSysCommand(AO.OBJID, 'Y', 'R 'AO.REPID',DOWN')
			end
		rc = hmc~terminate
		end
	return


IXC102A:

-- 98 IXC102A XCF IS WAITING FOR SYSTEM SY3 DEACTIVATION. REPLY DOWN WHEN MVS ON SY3 HAS BEEN SYSTEM RESET

	parse var AO.TEXT.1 . 'WAITING FOR SYSTEM ' SysName .

-- HWMC0020I  RESETNORMAL|RESETCLEAR Command completed on CPCA TESTA rc=0
--	rc = TRAP("DELETE ID("TRXid~Name".HWMC0020I."SysName")")
--	rc = TRAP("ADD ID("TRXid~Name".HWMC0020I."SysName")",
--   	       "MASK(HWMC0020I RESET* Command completed *)",
--   	       "SYSID("SysName")",
--      	    "ACTION(REXX AUTOXCF.REX) PARM(REPLYDOWN" AO.REPID AO.OBJID")",
--         	 "ENABLE")
	rc = shrvput('AUTOXCF', 'IXC102A.'SysName'.REPID', AO.REPID)
	rc = shrvput('AUTOXCF', 'IXC102A.'SysName'.OBJID', AO.OBJID)
	rc = shrvput('AUTOXCF', 'IXC102A.'SysName'.OBJNM', AO.OBJNM)
	rc = shrvput('AUTOXCF', 'IXC102A.'SysName'.HMCNM', AO.HMCNM)
	return


IXC220W:

-- IXC220W XCF IS UNABLE TO CONTINUE: WAIT STATE CODE: 0A2 REASON CODE:
-- 004,
-- AN OPERATOR REQUESTED PARTITIONING WITH THE VARY XCF COMMAND

	call SysSleep(5)

	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName, HMC.CommunityName, 'HWMCA_EVENT_COMMAND_RESPONSE', HMC.ApiTimeOut)
	rc = hmc~initialize
	rc = hmc~ResetClearCommand(AO.OBJID)
	rc = hmc~terminate
	
	SysName = GetSysName(AO.OBJNM)

	parse value shrvget('AUTOXCF', 'IXC102A.'SysName'.REPID') with rc ReplyId
	if rc = 1 then do
		parse value shrvget('AUTOXCF', 'IXC102A.'SysName'.OBJID') with rc ObjectId
		parse value shrvget('AUTOXCF', 'IXC102A.'SysName'.OBJNM') with rc ObjectName
		parse value shrvget('AUTOXCF', 'IXC102A.'SysName'.HMCNM') with rc HMCName

		rc = shrvdel('AUTOXCF', 'IXC102A.'SysName'.REPID')
		rc = shrvdel('AUTOXCF', 'IXC102A.'SysName'.OBJID')
		rc = shrvdel('AUTOXCF', 'IXC102A.'SysName'.OBJNM')
		rc = shrvdel('AUTOXCF', 'IXC102A.'SysName'.HMCNM')

		HMC. = GetHMCConfig(HMCName)
		hmc = .hwmca~new(HMC.HostName, HMC.CommunityName, 'HWMCA_EVENT_COMMAND_RESPONSE', HMC.ApiTimeOut)
		rc = hmc~initialize
		rc = hmc~SendOpSysCommand(ObjectId, 'Y', 'R 'ReplyId',DOWN')
		rc = hmc~terminate
		end

	return
	
ResetClear:

--	rc = TRAP("DELETE ID("AO.TRAP")")
	parse arg ObjectName
	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName, HMC.CommunityName, 'HWMCA_EVENT_COMMAND_RESPONSE', HMC.ApiTimeOut)
	rc = hmc~initialize
	rc = hmc~ResetClearCommand(ObjectName, )
	rc = hmc~terminate
	return

::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'