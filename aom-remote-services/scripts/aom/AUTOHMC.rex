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
				RC = TRAP("ADD ID("TRXid~Name".HWMC) MASK(HWMC?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
--				RC = TRAP("ADD ID("TRXid~Name".HWMC0100I) MASK(HWMC0100I +?*) SYSID(*) ACTION(REXX "TRXid~Exec") ENABLE")
				end
			when Token = 'STOP' then do
				RC = TRAP("DEL ID("TRXid~Name"*)")
				end
			when Token = 'ACTIVATE' then do
				parse var Parm AO.HMCNM AO.OBJID
				call ActivateConsole
				end
			when Token = 'DEACTIVATE' then do
				parse var Parm AO.HMCNM AO.OBJID
				call DeactivateConsole
				end
			when Token = 'TEST' then do
--				call Queue2Speaker MyQueue, "Attention! This is a test. 1, 2, 3, A, B, C"
--				call Queue2Speaker MyQueue, "Caution! This is a test. 1, 2, 3, A, B, C"
--				call Queue2Speaker MyQueue, "A B C D E F G H I J K L M N O P Q R S T U V W X Y Z"
				AO.HMCNM = 'TEST'
				AO.TEXT.1 = 'TEST von Sendmail'
				call Sendmail
				end
			otherwise
			say '+++ Activity' Token 'not supported'
			end
		end

	when AO.TTYPE = 'WTO' then do
		if AO.REPID = '' then parse var AO.TEXT.1 MsgId .
							  else parse var AO.TEXT.1 . MsgId .

   	end

	when AO.TTYPE = 'HMC' then do
		parse var AO.TEXT.1 MsgId .

--	HWMC0001I  CPCA is now owner of RXQ_AOMRS_IMAGE_CPCA_CFA1 (1832)

--	HWMC0010I  Hardware Management Console Application is starting on console CPCB

--	HWMC0020I  SEND OPSYS Command completed on CPCA CFA2 (1.3.6.1.4.1.2.6.42.2.0.2470290782) RC = 101

--	HWMC0100I  n/a (1.3.6.1.4.1.2.6.42.2.0.423538972) is changing status from Not Operating to Not Operating
--	HWMC0100I  CPCA TESTA (1.3.6.1.4.1.2.6.42.2.0.423538972) is changing status from Not Operating to Not Operating

--	HWMC0107I  CPCB TESTB (1.3.6.1.4.1.2.6.42.2.0.278761880) has been created
--	HWMC0108I  CPCB PRODB (1.3.6.1.4.1.2.6.42.2.0.1804447932) has been destroyed

--	HWMC0201I  CPCA TESTA (1.3.6.1.4.1.2.6.42.2.0.423538972) is entering exception state. Current status is Not Operating

--	HWMC0300I  Service authorization complete - CPC Image List: CPCA CFA1,CPCA CFA2,CPCA PRODA,CPCA R3A,CPCA TESTA
--	HWMC0300I  Service authorization complete - CPC Image List: CFA1,CFA2,PRODA,R3A,TESTA

   	select
      	when MsgId = 'HWMC0001I' then call HWMC0001I
      	when MsgId = 'HWMC0010I' then call HWMC0010I
      	when MsgId = 'HWMC0020I' then call HWMC0020I
      	when MsgId = 'HWMC0100I' then call HWMC0100I
      	when MsgId = 'HWMC0201I' then nop
      	when MsgId = 'HWMC0202I' then nop
      	when MsgId = 'HWMC0300I' then call HWMC0300I
	      otherwise
   	   end
		
--		if AO.RXQNM = GetSettings('RexxQueuePrefix')'EVENTS' then do
--		if AO.SYSID = 'SNMP' then do
--			parse var AO.TEXT.1 . m1 '(' . ')' m2
--			call Queue2Speaker MyQueue, "Attention!" m1 m2
--			q. = IssuePagingRequest(TRXid,, AO.TEXT.1)
--			end
--   	call Sendmail 
   	end

--	otherwise
--	say "invalid AO.TTYPE" AO.TTYPE
   end

return


HWMC0001I:

--	HWMC0001I  CPCA is now owner of RXQ_AOMRS_IMAGE_CPCA_TESTA (1816)
--	MAT 3460/1992:000000000051 HMC(HWMC0001I  CPCA is now owner of RXQ_AOMRS_IMAGE_CPCA_TESTA (1816))
--	                           TRAP(AUTOHMC.HWMC) REPID() SYSID() TIME(11:18:29) DATE(2003.056)
--	                           ALARM(0) PRTY(0) HELD(0) BROADCAST(0) REFRESH(0) PROMPT()
--	                           HMC(CPCA) MSGID(00000000005) RXQNM(RXQ_AOMRS_IMAGE_CPCA_TESTA)
--	                           OBJTYPE(6) OBJNAME(CPCA TESTA) OBJID(1.3.6.1.4.1.2.6.42.2.0.423538972)
--	                           ACTION(REXX AUTOHMC) PARM()
	if AO.MSGBC = 0 & AO.OBJTYP = 6 then do
		call ActivateConsole
		end

	return




HWMC0010I:

-- HWMC0010I  Hardware Management Console Application is starting on console HMC1
-- MAT 2180/2184:004674331271 HMC(HWMC0010I  Hardware Management Console Application is starting on console HMC1)
--                            TRAP(AUTOHMC.HWMC) REPID() SYSID(SNMP) TIME(21:28:23) DATE(2004.111)
--                            ALARM(0) PRTY(0) HELD(0) BROADCAST(0) REFRESH(0) PROMPT()
--                            HMC(HMC1) MSGID(00467433127) RXQNM(RXQ_AOMRS_EVENTS)
--                            OBJTYPE(0) OBJNAME(HMC1) OBJID()
--                            ACTION(REXX AUTOHMC) PARM()

	if AO.MSGBC = 0 then do
		if AO.SYSID = 'SNMP' then do
			parse var AO.TEXT.1 . m1
			call Queue2Speaker MyQueue, "Attention!" m1
			end
		end
	return



HWMC0020I:
--	HWMC0020I  SEND OPSYS Command completed on CPCA PRODA (1.3.6.1.4.1.2.6.42.2.0.1647218744) RC = 0
--	MAT 3540/3544:000000000081 HMC(HWMC0020I  SEND OPSYS Command completed on CPCA PRODA (1.3.6.1.4.1.2.6.42.2.0.1647218744) RC = 0)
--	                           TRAP(AUTOHMC.HWMC) REPID() SYSID() TIME(14:58:31) DATE(2003.056)
--	                           ALARM(0) PRTY(0) HELD(0) BROADCAST(1) REFRESH(0) PROMPT()
--	                           HMC(CPCA) MSGID(00000000008) RXQNM(RXQ_AOMRS_EVENTS)
--	                           OBJTYPE(6) OBJNAME(CPCA PRODA) OBJID(1.3.6.1.4.1.2.6.42.2.0.1647218744)
--	                           ACTION(REXX AUTOHMC) PARM()
	if AO.RXQNM \= GetSettings('RexxQueuePrefix')'EVENTS' then return

return
	
	parse var AO.TEXT.1 . 'completed on ' CPCname LPARname .
	if pos(CPCname'_'LPARname, AO.RXQNM) > 0 then do
		q. = IssuePagingRequest(TRXid,, AO.TEXT.1)
		end
	return



HWMC0100I:

--	HWMC0100I  CPCB (1.3.6.1.4.1.2.6.42.1.0.3603133526) is changing status from Operating to Link Not Active
--	MAT 3288/1872:000000000371 HMC(HWMC0100I  CPCB (1.3.6.1.4.1.2.6.42.1.0.3603133526) is changing status from Operating to Link Not Active)
--	                           TRAP(AUTOHMC.HWMC) REPID() SYSID() TIME(16:42:51) DATE(2003.052)
--	                           ALARM(0) PRTY(0) HELD(0) BROADCAST(0) REFRESH(0) PROMPT()
--	                           HMC(HMC2) MSGID(00000000037) RXQNM(RXQ_AOMRS_EVENTS)
--	                           OBJTYPE(5) OBJNAME(CPCB) OBJID(1.3.6.1.4.1.2.6.42.1.0.3603133526)
--	                           ACTION(REXX AUTOHMC) PARM()

	if AO.MSGBC = 0 then do
		parse var AO.TEXT.1 . CPCImage . 'from' fromStatus 'to' toStatus
		toStatus = toStatus~translate
		if toStatus = 'OPERATING' then call ActivateConsole
		if toStatus = 'LINK NOT ACTIVE' then call Sendmail 

		if AO.SYSID = 'SNMP' then do
			parse var AO.TEXT.1 . m1 '(' . ')' m2
			call Queue2Speaker MyQueue, "Attention!" m1 m2
			end
		end
	return



--HWMC0202I:
---- HWMC0202I  CPCB PRODB Leaving exception state. Current status is Operating
--
--	if AO.OBJNM~translate('_', ' ') = substr(AO.RXQNM,5) then do
--		-- this is a message from my own object
--		RC = TRAP("DEL ID("TRXid~Name"."".IEE712I)")
--		RC = TRAP("ADD ID("TRXid~Name".IEE712I) MASK(IEE712I ?*) SYSID(*) ACTION(REXX "TRXid~Name") ENABLE")
--
--		end
--		
--	return


HWMC0300I:
-- HWMC0300I  Disabled wait - CPC Image List: CPCA CFA1,CPCA CFA2,CPCA PRODA,CPCA R3A,CPCA TESTA
-- HWMC0300I  Sysplex timer problem - CPC Image List: CPCA CFA1,CPCA CFA2,CPCA PRODA,CPCA R3A,CPCA TESTA
--	HWMC0300I  Service authorization complete - CPC Image List: 
--	MAT 812/2144:000000000011 HMC(HWMC0300I  Service authorization complete - CPC Image List: )
--	                          TRAP(AUTOHMC.HWMC) REPID() SYSID() TIME(10:28:55) DATE(2003.055)
--	                          ALARM(0) PRTY(0) HELD(0) BROADCAST(0) REFRESH(0) PROMPT()
--	                          HMC(HMC2) MSGID(00000000001) RXQNM(RXQ_AOMRS_EVENTS)
--                           OBJTYPE(0) OBJNAME(HMC2) OBJID(1.3.6.1.4.1.2.6.42.0)
--	                          ACTION(REXX AUTOHMC) PARM()


	if AO.RXQNM \= GetSettings('RexxQueuePrefix')'EVENTS' then return
	if AO.SYSID \= 'SNMP' then return

	select
		when pos('Sysplex timer problem', AO.TEXT.1) > 0 then nop
		otherwise
--		q. = IssuePagingRequest(TRXid,, AO.TEXT.1)
--
--		do i = 1 to q.AOQLINE.0
--			say q.AOQLINE.1
--			end
		end

	return

	
ActivateConsole:

	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName,,
	                 HMC.CommunityName,,
	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
	                 HMC.ApiTimeOut)
	RC = hmc~initialize
	if AO.OBJTYP = 0 then AO.OBJTYP = hmc~GetObjectType(AO.OBJID)
	if AO.OBJTYP = 6 then do
		RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'V CN(*),ACTIVATE')
		RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'V CN(*),ROUT=ALL,MSCOPE=*,INTIDS=Y,UNKNIDS=Y')
		end
	RC = hmc~terminate
		
	return


DeactivateConsole:

	HMC. = GetHMCConfig(AO.HMCNM)
	hmc = .hwmca~new(HMC.HostName,,
	                 HMC.CommunityName,,
	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
	                 HMC.ApiTimeOut)
	RC = hmc~initialize
	RC = hmc~SendOpSysCommand(AO.OBJID, 'N', 'V CN(*),DEACTIVATE')
	RC = hmc~terminate
	return


Sendmail:


	Data.1 = "send to(christian.kulovits@austrian.com) from("GetSettings('AOMrsInstance')"@austrian.com) subject('("AO.HMCNM") "AO.TEXT.1"') DATA('"AO.TEXT.1"')"
	QueueName = GetSettings('RexxQueuePrefix')'SMTP'
	MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data.)
	q. = MyQueue~PullAOMrsQueue(30, 'Message has been queued, no confirmation received !')

	do i = 1 to q.AOQLINE.0
		say q.AOQLINE.1
		end
	
	return


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'HWMCA.CLS'

::REQUIRES "OREXXOLE.CLS"