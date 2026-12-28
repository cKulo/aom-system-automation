/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

--signal on halt
--  signal on syntax

call SysCls
say ""
say "AOM Remote Services, Operations Management started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

mParm = .OMParse~new

mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("  AOMrsOM   ACTIVATE       CPC( cpc-name )")
mParm~syntax("                         [ FORCE( NO | YES ) ]")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ LPAR( partition-name ) ]")
mParm~syntax("                         [ PROFILE( profile-name ) ]")
mParm~syntax("")
mParm~syntax("            CMD            CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ PRIORITY( NO | YES ) ]")
mParm~syntax("                         [ TEXT( text-string ) ]")
mParm~syntax("")
mParm~syntax("            DEACTIVATE     CPC( cpc-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ LPAR( partition-name ) ]")
mParm~syntax("                         [ FORCE( NO | YES ) ]")
mParm~syntax("")
mParm~syntax("            LOAD           CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ CLEAR( NO | YES ) ]")
mParm~syntax("                         [ FORCE( NO | YES ) ]")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ IPLADDR( device-address | NEXT | LAST ) ]")
mParm~syntax("                         [ IPLPARM( parameter-string | NEXT | LAST ) ]")
mParm~syntax("                         [ IPLTIMEOUT( time-out ) ]")
mParm~syntax("                         [ PROFILE( profile-name ) ]")
mParm~syntax("                         [ STORESTATUS( NO | YES ) ]")
mParm~syntax("")
mParm~syntax("            PROFILE        READ")
mParm~syntax("                           CPC( cpc-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ NAME( profile-name | *) ]")
mParm~syntax("                         [ TYPE( RESET | IMAGE | LOAD ) ]")
mParm~syntax("")
mParm~syntax("            PROFILE        UPDATE")
mParm~syntax("                           CPC( cpc-name )")
mParm~syntax("                           NAME( profile-name )")
mParm~syntax("                           TYPE( RESET | IMAGE | LOAD )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("                         [ CAPPED( YES | NO ) ]")
mParm~syntax("                         [ IOCDS( io-config-data-set | ACTIVE ) ]")
mParm~syntax("                         [ IPLADDR( device-address | NEXT | LAST ) ]")
mParm~syntax("                         [ IPLPARM( parameter-string | NEXT | LAST ) ]")
mParm~syntax("                         [ WEIGHT( processing-weight ) ]")
mParm~syntax("")
mParm~syntax("            QUERY          HMC( hmc-name ) | SE( service-element-name )")
mParm~syntax("")
mParm~syntax("            RESET          CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ CLEAR( NO | YES ) ]")
mParm~syntax("                         [ FORCE( NO | YES ) ]")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("")
mParm~syntax("            RESTART        CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("")
mParm~syntax("            START          CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("")
mParm~syntax("            STARTMGR")
mParm~syntax("")
mParm~syntax("            STOP           CPC( cpc-name )")
mParm~syntax("                           LPAR( partition-name )")
mParm~syntax("                         [ HMC( hmc-name ) ]")
mParm~syntax("")
mParm~syntax("            STOPMGR")
mParm~syntax("")

mParm~rsvwd("MODE default(STARTMGR) help('Processing Mode')")
mParm~name("STARTMGR")
mParm~name("STOPMGR")
mParm~name("ACTIVATE   subcmd(ACTIVATEMODE)")
mParm~name("CMD        subcmd(CMDMODE) alias(COMMAND)")
mParm~name("DEACTIVATE subcmd(DEACTIVATEMODE)")
mParm~name("LOAD       subcmd(LOADMODE)")
mParm~name("PROFILE    subcmd(PROFILEMODE)")
mParm~name("QUERY      subcmd(QUERYMODE)")
mParm~name("RESET      subcmd(RESETMODE) alias(SYSRESET)")
mParm~name("RESTART    subcmd(STARTMODE)")
mParm~name("START      subcmd(STARTMODE)")
mParm~name("STOP       subcmd(STARTMODE)")

mParm~subf('ACTIVATEMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD ')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')
mParm~keywd('PROFILEKWD ')
mParm~name('PROFILE subfield(PROFILESF)')
mParm~keywd('FORCEKWD default(FORCE)')
mParm~name('FORCE subfield(FORCESF)')

mParm~subf('CMDMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD default(LPARNAME)')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')
mParm~keywd('PRIORITYKWD default(PRIORITY)')
mParm~name('PRIORITY subfield(PRIORITYSF)')
mParm~keywd('TEXTKWD ')
mParm~name('TEXT subfield(TEXTSF)')
mParm~subf('TEXTSF')
mParm~posit("TEXT QSTRING ASIS prompt('Command text') help('Command text to be sent to the local operating system')")

mParm~subf('DEACTIVATEMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD ')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')
mParm~keywd('FORCEKWD default(FORCE)')
mParm~name('FORCE subfield(FORCESF)')

mParm~subf('LOADMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD default(LPARNAME)')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')
mParm~keywd('PROFILEKWD ')
mParm~name('PROFILE subfield(PROFILESF)')
mParm~keywd('CLEARKWD default(CLEAR)')
mParm~name('CLEAR subfield(CLEARSF)')
mParm~keywd('FORCEKWD default(FORCE)')
mParm~name('FORCE subfield(FORCESF)')
mParm~keywd('IPLADDRKWD')
mParm~name('IPLADDR subfield(IPLADDRSF)')
mParm~keywd('IPLPARMKWD')
mParm~name('IPLPARM subfield(IPLPARMSF)')
mParm~keywd('IPLTIMEOUTKWD default(IPLTIMEOUT)')
mParm~name('IPLTIMEOUT subfield(IPLTIMEOUTSF)')
mParm~keywd('STORESTATUSKWD default(STORESTATUS)')
mParm~name('STORESTATUS subfield(STORESTATUSSF)')

mParm~subf('PROFILEMODE')
mParm~rsvwd("OPERATION default(READ) help('operation you want to perform on the named profile')")
mParm~name("READ   subcmd(PROFILERMODE) alias(LIST)")
mParm~name("UPDATE subcmd(PROFILEUMODE) alias(CHANGE)")

mParm~subf('PROFILERMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('NAMEKWD default(NAME)')
mParm~name('NAME subfield(PROFILERSF)')
mParm~keywd('TYPEKWD default(TYPE)')
mParm~name('TYPE subfield(TYPESF)')

mParm~subf('PROFILEUMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('NAMEKWD default(NAME)')
mParm~name('NAME subfield(PROFILESF)')
mParm~keywd('TYPEKWD default(TYPE)')
mParm~name('TYPE subfield(TYPESF)')
mParm~keywd('IOCDSKWD')
mParm~name('IOCDS subfield(IOCDSSF)')
mParm~keywd('IPLADDRKWD')
mParm~name('IPLADDR subfield(IPLADDRSF)')
mParm~keywd('IPLPARMKWD')
mParm~name('IPLPARM subfield(IPLPARMSF)')
mParm~keywd('WEIGHTKWD')
mParm~name('WEIGHT subfield(WEIGHTSF)')
mParm~keywd('CAPPEDKWD')
mParm~name('CAPPED subfield(CAPPEDSF)')

mParm~subf('QUERYMODE')
mParm~keywd('HMCKWD default(HMCNAME)')
mParm~name('HMCNAME subfield(HMCSF) alias((SE))')

mParm~subf('RESETMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD default(LPARNAME)')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')
mParm~keywd('CLEARKWD default(CLEAR)')
mParm~name('CLEAR subfield(CLEARSF)')
mParm~keywd('FORCEKWD default(FORCE)')
mParm~name('FORCE subfield(FORCESF)')

mParm~subf('STARTMODE')
mParm~keywd('HMCKWD')
mParm~name('HMCNAME subfield(HMCSF)')
mParm~keywd('CPCKWD default(CPCNAME)')
mParm~name('CPCNAME subfield(CPCSF)')
mParm~keywd('LPARKWD default(LPARNAME)')
mParm~name('LPARNAME subfield(LPARSF) alias((IMAGENAME, CFNAME))')


mParm~subf('HMCSF')
mParm~ident("HMCNAME first(ALPHANUM) other(ALPHANUM) UPPERCASE validck(VerifyHMCName) prompt('Management Console Name') help('Name of a Hardware Management Console or Service Element')")

mParm~subf('CPCSF')
mParm~ident("CPCNAME first(ALPHANUM) other(ALPHANUM) UPPERCASE validck(VerifyCPCName) prompt('CPC Name') help('Name of CPC')")

mParm~subf('LPARSF')
mParm~ident("LPARNAME first(ALPHANUM) other(ALPHANUM) UPPERCASE validck(VerifyLPARName) prompt('LPAR Name') help('Name of CPC Image or LPAR, if CPC is running in logically partitioned mode')")

mParm~subf('PROFILESF')
mParm~ident("PROFILENAME first(ALPHANUM) other(ALPHANUM) UPPERCASE prompt('Profile Name') help('Name of profile')")

mParm~subf('PROFILERSF')
mParm~ident("PROFILENAME first(ALPHANUM) other(ALPHANUM) ASTERISK UPPERCASE default('*') prompt('Profile Name') help('Name of profile')")

mParm~subf('TYPESF')
mParm~rsvwd('TYPE default(LOAD)')
mParm~name('RESET')
mParm~name('IMAGE')
mParm~name('LOAD')

mParm~subf('CLEARSF')
mParm~keywd('CLEAR default(YES)')
mParm~name('YES')
mParm~name('NO')

mParm~subf('FORCESF')
mParm~keywd('FORCE default(NO)')
mParm~name('YES')
mParm~name('NO')

mParm~subf('PRIORITYSF')
mParm~keywd('PRIORITY default(NO)')
mParm~name('YES')
mParm~name('NO')

mParm~subf('CAPPEDSF')
mParm~keywd('CAPPED default(NO)')
mParm~name('YES')
mParm~name('NO')

mParm~subf('WEIGHTSF')
mParm~ident("WEIGHT INTEG validck(VerifyWEIGHT) prompt('Weight Value') help('Processing weight assigned to the logical partition')")

mParm~subf('IOCDSSF')
mParm~ident("IOCDS first(ALPHANUM) other(ALPHANUM) maxlen(2) UPPERCASE validck(VerifyIOCDS) prompt('IOCDS Value') help('Name of an I/O configuration data set, or ACTIVE')")

mParm~subf('IPLADDRSF')
mParm~ident("IPLADDR first(ALPHANUM) other(ALPHANUM) maxlen(4) UPPERCASE validck(VerifyIPLAddr) prompt('IPLADDR Value') help('Hexadecimal address to be used when performing the Load, or NEXT, LAST')")

mParm~subf('IPLPARMSF')
mParm~ident("IPLPARM first(ALPHANUM) other(ALPHANUM) maxlen(8) UPPERCASE validck(VerifyIPLParm) prompt('IPLPARM Value') help('Parameter string to be used when performing the Load, or NEXT, LAST')")

mParm~subf('IPLTIMEOUTSF')
mParm~ident("IPLTIMEOUT integ default(60) help('a time-out value')")

mParm~subf('STORESTATUSSF')
mParm~keywd('STORESTATUS default(NO)')
mParm~name('YES')
mParm~name('NO')

mParm~endp

--mParm~PrintPCL

PDL. = mParm~parse(arg(1), 'NOTRACE PROMPT MSG HELP')

select
	when PDL.SYNTAX = 0 then do
		say 'Command accepted, please wait ...'
		end
	when PDL.SYNTAX = 4 then do
		-- ? entered 
		return
		end
	when PDL.SYNTAX = 8 then do
		say 'Command terminated due to attention'
		return
		end
	otherwise
	say 'Parse failed with return code' PDL.SYNTAX
	return
	end

--mParm~PrintPDL
--mParm~PrintPCL

RxqPrefix = GetSettings('RexxQueuePrefix')
QueueName = RxqPrefix'OPERATIONS_MANAGER'

call RxHwmcaDefineVars

ProcMode = PDL.MODE.DATA

select
   when ProcMode = 'STARTMGR' then do
      OpMgrQueue = .AOMrsQueue~new(TRXid, QueueName)
      mParm~DisableKeyWordName('MODE', 'STARTMGR')
      mParm~DisableKeyWordName('MODE', 'STOPMGR')

      do forever
     		drop Data.
      	q. = OpMgrQueue~PullAOMrsQueue(-1)
      
      	if q.AOQCMD \= '' then do
      		say q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
      		select
      			when q.AOQCMD~translate = 'STOPMGR' then do
  	            	Data.0 = 1
  	            	Data.1 = "Operations Management is stopping ...."
        				say Data.1
      				if q.AOQQNAME \= '' then do
   	      			OpMgrQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
   	      			end
         			exit
	     				end
      			otherwise
            	Data.0 = 1
            	Data.1 = "Invalid Queue Command:" q.AOQCMD
     				say Data.1
    				if q.AOQQNAME \= '' then do
  	      			OpMgrQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
  	      			end
      			end
      		iterate
      		end
      
      	if q.AOQLINE.0 > 0 then do
--      		mParm~trace('I')
      		PDL. = mParm~parse(q.AOQLINE.1, 'NOPROMPT NOMSG HELP')
            select
            	when PDL.SYNTAX = 0 then do
            		-- PARSE completed successfully
               	Data. = ExecuteOMCommand()
               	end
					when PDL.SYNTAX = 4 then do
	            	Data.0 = PDL.MSG.0
               	do i = 1 to PDL.MSG.0
               		Data.i = PDL.MSG.i
               		end
               	end
               otherwise
            	Data.0 = 0
            	do i = 1 to PDL.MSG.0
            		Data.i = PDL.MSG.i
            		end
            	Data.0 = i
            	Data.i = 'Parse failed with return code' PDL.SYNTAX
            	end
      
      		if q.AOQQNAME \= '' then do
      			OpMgrQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
      			end
          	end
      	end
   	end

   when ProcMode = 'STOPMGR' then do
      OpMgrQueue = .AOMrsQueue~new(TRXid, QueueName)
		Data.1 = Parms
   	OpMgrQueue~QueueAOMrsQueue(, 0,, Data., 'STOPMGR')
   	say 'STOPMGR command completed !'
		end

	otherwise
	Data. = ExecuteOMCommand()
	do i = 1 to Data.0
		say Data.i
		end
   end

return


ExecuteOMCommand:

	drop Data.
   Data.0 = 0
   Command = PDL.MODE.DATA

   if PDL.HMCNAME.FLAGS = 'PRESENT' then argHMC = PDL.HMCNAME.DATA.1
                                    else argHMC = PDL.CPCNAME.DATA.1
	argCPC         = PDL.CPCNAME.DATA.1
	argLPAR        = PDL.LPARNAME.DATA.1

  	HMC. = GetHMCConfig(argHMC)
  	if HMC.Name = '' then do
     	-- HMC config data unavailable
  		Data.0 = 1
  		Data.1 = "Configuration data not available for HMC" argHMC
		return Data.
  		end

  	hmc = .hwmca~new(HMC.HostName,,
	                 HMC.CommunityName,,
	                 'HWMCA_EVENT_COMMAND_RESPONSE HWMCA_SNMP_VERSION_2',,
	                 HMC.ApiTimeOut,,
	                 'NOTRACE')
  	RC = hmc~initialize
  	if RC \= HWMCA_DE_NO_ERROR then do
  		-- HMC API initialisation failed
  		Data.0 = 1
  		Data.1 = "API initialisation failed for HMC" argHMC
  		return Data.
  		end

	if Command \= 'QUERY' then do
		CPCObject.ID = hmc~GetObjectId(argCPC, HWMCA_CPC_OBJECT)
   	if CPCObject.ID = 0 then do
     		Data.0 = 1
     		Data.1 = "CPC Object" argCPC "not valid for console" 
     		return Data.
   		end
   
   	if argLPAR \= '' then do
   		-- Load CPC Image ( CPC in logically partitioned mode )
   		Object.NAME = argLPAR
   		Object.ID = hmc~GetCPCImageId(argCPC, argLPAR)
   		end
   	else do
   		-- Load CPC Image
   		Object.NAME = argCPC
   		Object.ID = CPCObject.ID
   		end
   	end
      	
   select
      when Command = 'ACTIVATE' then do
      	argProfile     = PDL.PROFILENAME.DATA.1
      	argFORCE       = PDL.FORCE.DATA
      	
      	if argProfile \= '' then do
--         	ProfileObject.ID = hmc~GetObjectId(argProfile, HWMCA_ACT_PROFILE_LOAD, HMC.Name)
--
--         	if ProfileObject.ID \= 0 then do
--         		PROFILE. = hmc~getprofile(ProfileObject.ID, HWMCA_ACT_PROFILE_LOAD)
--         		do i over PROFILE.
--         			say 'PROFILE.'i'='PROFILE.i
--         			end
--         		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_ACT_PROFILE_IPLPARM_SUFFIX)
--         		RC = hmc~set(Attrid, HWMCA_TYPE_OCTETSTRING, '')
--         		PROFILE. = hmc~getprofile(ProfileObject.ID, HWMCA_ACT_PROFILE_LOAD)
--         		do i over PROFILE.
--         			say 'PROFILE.'i'='PROFILE.i
--         			end
--         		end
         	end
      
      	cc = hmc~ActivateCommand(Object.ID,,
      	                         argProfile,,
      	                         argFORCE~left(1))
      	end
      	
      when Command = 'CMD' then do
      	argPRIORITY = left(PDL.PRIORITY.DATA,1)
      	argTEXT = PDL.TEXT.DATA.1

        	cc = hmc~SendOpSysCommand(Object.ID, argPRIORITY, argTEXT)
      	end
      	
      when Command = 'DEACTIVATE' then do
      	argFORCE       = PDL.FORCE.DATA
      	
      	cc = hmc~DeactivateCommand(Object.ID,,
      	                           argFORCE~left(1))
       	end

      when Command = 'LOAD' then do
      	argProfile     = PDL.PROFILENAME.DATA.1
      	argFORCE       = PDL.FORCE.DATA
      	argIPLADDR     = PDL.IPLADDR.DATA.1
      	argIPLPARM     = PDL.IPLPARM.DATA.1
      	argCLEAR       = PDL.CLEAR.DATA
      	argIPLTIMEOUT  = PDL.IPLTIMEOUT.DATA.1
      	argSTORESTATUS = PDL.STORESTATUS.DATA
      	
      	if argProfile \= '' then do
         	ProfileObject.ID = hmc~GetObjectId(argProfile, HWMCA_ACT_PROFILE_LOAD, HMC.Name)

         	if ProfileObject.ID \= 0 then do
         		PROFILE. = hmc~GetProfile(ProfileObject.ID, HWMCA_ACT_PROFILE_LOAD)
         		if PROFILE.0 = 1 then do
         			if argIPLADDR = '' then argIPLADDR = PROFILE.1.IPLADDR
         			if argIPLPARM = '' then argIPLPARM = PROFILE.1.IPLPARM
         			end
         		else do
				  		Data.0 = 1
				  		Data.1 = "Load Activation Profile" argProfile "could not be retrieved" 
				  		return Data.
         			end
        			end
         	else do
			  		Data.0 = 1
			  		Data.1 = "Load Activation Profile" argProfile "not found" 
			  		return Data.
         		end
         	end
      
--      	oldTrace = hmc~trace('I')
      	cc = hmc~LoadCommand(Object.ID,,
      	                     argIPLADDR,,
      	                     argIPLPARM,,
      	                     argClear~left(1),,
      	                     argIPLTIMEOUT,,
      	                     argSTORESTATUS~left(1),,
      	                     argFORCE~left(1))
      	end

      when Command= 'PROFILE' then do
      	argOperation   = PDL.OPERATION.DATA
      	argProfile     = PDL.PROFILENAME.DATA.1
      	argType        = PDL.TYPE.DATA

			ProfileType.0 = 1
			select
				when argType = 'RESET' then ProfileType.1 = HWMCA_ACT_PROFILE_RESET
				when argType = 'IMAGE' then ProfileType.1 = HWMCA_ACT_PROFILE_IMAGE
				when argType = 'LOAD'  then ProfileType.1 = HWMCA_ACT_PROFILE_LOAD
				otherwise
				ProfileType.0 = 3
				ProfileType.1 = HWMCA_ACT_PROFILE_RESET
				ProfileType.2 = HWMCA_ACT_PROFILE_IMAGE
				ProfileType.3 = HWMCA_ACT_PROFILE_LOAD
				end

			select
				when argOperation = 'READ' then do
					PROFILE.0 = 0
					if argProfile = '*' then do i = 1 to ProfileType.0
              		PTYP. = hmc~GetProfiles(CPCObject.ID, ProfileType.i)
              		do c over PTYP.
              			parse var c c1 '.' c2
              			if c1 = '0' then iterate
              			p = Profile.0 + c1
              			PROFILE.p.c2 = PTYP.c
	              		end
	              	PROFILE.0 = PROFILE.0 + PTYP.0
						end
					else do
		         	ProfileObject.ID = hmc~GetObjectId(argProfile, ProfileType, CPCObject.ID)
               	if ProfileObject.ID \= 0 then do
               		PROFILE. = hmc~GetProfile(ProfileObject.ID, ProfileType)
               		end
               	else do
               		-- profile not found
					  		Data.0 = 1
					  		Data.1 = "Profile" argProfile "not found" 
					  		return Data.
               		end
						end

					Data.0 = 0
					call FormatProfile
	       		return Data.
					end

				when argOperation = 'UPDATE' then do
    			  	argIOCDS     = PDL.IOCDS.DATA.1
    			  	argIPLADDR   = PDL.IPLADDR.DATA.1
    			  	argIPLPARM   = PDL.IPLPARM.DATA.1
    			  	argWEIGHT    = PDL.WEIGHT.DATA.1
    			  	argCAPPED    = PDL.CAPPED.DATA
    			  	
	         	ProfileObject.ID = hmc~GetObjectId(argProfile, ProfileType.1, CPCObject.ID)
            	if ProfileObject.ID \= 0 then do

            		if ProfileType.1 = HWMCA_ACT_PROFILE_RESET then do
            			if argIOCDS \= '' then do
                  		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_ACT_PROFILE_IOCDS_SUFFIX)
                  		RC = hmc~Set(AttrId, HWMCA_TYPE_OCTETSTRING, argIOCDS)
            				end
            			end

            		if ProfileType.1 = HWMCA_ACT_PROFILE_IMAGE then do
               		if argWEIGHT \= '' then do
                  		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_WEIGHT_SUFFIX)
                  		RC = hmc~Set(AttrId, HWMCA_TYPE_INTEGER, argWEIGHT)
               			end
               		if argCAPPED \= '' then do
               			if argCAPPED = 'YES' then argCAPPED = HWMCA_TRUE
               			                     else argCAPPED = HWMCA_FALSE
                  		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_CAPPED_SUFFIX)
                  		RC = hmc~Set(AttrId, HWMCA_TYPE_INTEGER, argCAPPED)
               			end
            			end
            			
            		if ProfileType.1 = HWMCA_ACT_PROFILE_IMAGE,
            		 | ProfileType.1 = HWMCA_ACT_PROFILE_LOAD then do
               		if argIPLADDR \= '' then do
               			if argIPLADDR = 'NEXT' then argIPLADDR = ''
                  		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_ACT_PROFILE_IPLADDR_SUFFIX)
                  		RC = hmc~Set(AttrId, HWMCA_TYPE_OCTETSTRING, argIPLADDR)
               			end
               		if argIPLPARM \= '' then do
               			if argIPLPARM = 'NEXT' then argIPLPARM = ''
                  		AttrId = hmc~BuildAttributeId(ProfileObject.ID, HWMCA_ACT_PROFILE_IPLPARM_SUFFIX)
                  		RC = hmc~Set(AttrId, HWMCA_TYPE_OCTETSTRING, argIPLPARM)
	            			end
            			end
              		PROFILE. = hmc~GetProfile(ProfileObject.ID, ProfileType.1)
   					Data.0 = 0
   					call FormatProfile
   	       		return Data.
             		end
            	else do
            		-- profile not found
				  		Data.0 = 1
				  		Data.1 = "Profile" argProfile "not found" 
				  		return Data.
            		end

	        		end
         		
				otherwise
				end
				
     		end

      when Command= 'QUERY' then do
			CPC. = hmc~GetConfig
			call FormatCPC
			return Data.
      	end

      when Command= 'START' then do
        	cc = hmc~StartCommand(Object.ID)
      	end

      when Command = 'STOP' then do
        	cc = hmc~StopCommand(Object.ID)
      	end

      when Command = 'RESET' then do
      	argFORCE       = PDL.FORCE.DATA
      	argCLEAR       = PDL.CLEAR.DATA

      	if argClear~left(1)~translate = 'Y' then do
      		-- perform RESETCLEAR
	        	cc = hmc~ResetClearCommand(Object.ID, argForce~left(1))
      		end
      	else do
      		-- perform RESETNORMAL
	        	cc = hmc~ResetNormalCommand(Object.ID, argForce~left(1))
      		end
	   	end

      when Command = 'RESTART' then do
        	cc = hmc~PSWRestartCommand(Object.ID)
      	end
      end

  	hmc~terminate

	Data.0 = 1
	Data.1 = 'Command' Command 'completed with rc =' cc

	if cc \= 0 then do
		MSG. = hmc~GetMessageText(cc)
		d = Data.0
		do i = 1 to MSG.0
			d = d + 1
			Data.d = MSG.i
			end
		Data.0 = d
		end
      		
	return Data.


FormatProfile:

	do i = 1 to  PROFILE.0
		l = Data.0 + 1
		Data.0 = l
		select 
			when PROFILE.i.TYPE = HWMCA_ACT_PROFILE_RESET then do
				Data.l = "NAME("PROFILE.i.NAME") TYPE(RESET)",
				         "IOCDS("PROFILE.i.IOCDS")"
				end
			when PROFILE.i.TYPE = HWMCA_ACT_PROFILE_IMAGE then do
				if PROFILE.i.IPLADDR = '' then PROFILE.i.IPLADDR = 'NEXT'
				if PROFILE.i.IPLPARM = '' then PROFILE.i.IPLPARM = 'NEXT'
				Data.l = "NAME("PROFILE.i.NAME") TYPE(IMAGE)",
				         "IPLADDR("PROFILE.i.IPLADDR")",
				         "IPLPARM("PROFILE.i.IPLPARM")",
				         "CAPPED("word('NO YES',PROFILE.i.CAPPED+1)")",
				         "WEIGHT("PROFILE.i.WEIGHT")"
				end
			when PROFILE.i.TYPE = HWMCA_ACT_PROFILE_LOAD then do
				if PROFILE.i.IPLADDR = '' then PROFILE.i.IPLADDR = 'NEXT'
				if PROFILE.i.IPLPARM = '' then PROFILE.i.IPLPARM = 'NEXT'
				Data.l = "NAME("PROFILE.i.NAME") TYPE(LOAD)",
				         "IPLADDR("PROFILE.i.IPLADDR")",
				         "IPLPARM("PROFILE.i.IPLPARM")"
				end
			end
		end
   return
    
FormatCPC:
	l = Data.0
	do c = 1 to  CPC.0
		l = l + 1
		Data.l = "CPC("CPC.c.NAME")"
		s1 = ' '~copies(Data.l~length)
		Data.l = Data.l "TYPE("hmc~TranslateObjectType(CPC.c.TYPE)")",
		                "CPCID("CPC.c.CPCID")"
		l = l + 1
		Data.l = s1 "CPCTYPE("CPC.c.CPCTYPE") MODEL("CPC.c.CPCMODEL") CPCSERIAL("CPC.c.CPCSERIAL") MACHINE SERIAL("CPC.c.MSERIAL")"
		l = l + 1
		Data.l = s1 "IPADDRESS("CPC.c.IPADDRESS") SNADDRESS("CPC.c.SNAADDRESS")"
		l = l + 1
		Data.l = s1 "STATUS("hmc~TranslateStatus(CPC.c.STATUS)")",
		            "ASTATUS("hmc~TranslateStatus(CPC.c.ASTATUS)")"
		l = l + 1
		Data.l = s1 "IMLMODE("hmc~TranslateIMLMode(CPC.c.IMLMODE)")",
		            "ACTIVATION PROFILE("CPC.c.ACTPROF")",
   		         "LAST ACTIVATION PROFILE("CPC.c.LACTPROF")"
		do i = 1 to CPC.c.IMAGE.0
			l = l + 1
			Data.l = "  IMAGE("CPC.c.IMAGE.i.NAME")"
			s2 = ' '~copies(Data.l~length)
			Data.l = Data.l "TYPE("hmc~TranslateObjectType(CPC.c.IMAGE.i.TYPE)")",
			                "PARENT("CPC.c.IMAGE.i.PNAME")"
			l = l + 1
			Data.l = s2 "STATUS("hmc~TranslateStatus(CPC.c.IMAGE.i.STATUS)")",
			            "ASTATUS("hmc~TranslateStatus(CPC.c.IMAGE.i.ASTATUS)")"
			if CPC.c.IMAGE.i.TYPE = HWMCA_CPC_IMAGE_OBJECT then do
				l = l + 1
   			Data.l = s2 "OSNAME("CPC.c.IMAGE.i.OSNAME")",
   			            "OSTYPE("CPC.c.IMAGE.i.OSTYPE")",
   			            "OSLEVEL("CPC.c.IMAGE.i.OSLEVEL")",
   			            "SYSPLEX("CPC.c.IMAGE.i.SYSPNAME")",
   		               "ACTIVATION MODE("hmc~TranslateIMLMode(CPC.c.IMAGE.i.IMLMODE)")"
				end
			l = l + 1
   		Data.l = s2 "ACTIVATION PROFILE("CPC.c.IMAGE.i.ACTPROF")",
   		            "LAST ACTIVATION PROFILE("CPC.c.IMAGE.i.LACTPROF")"
			l = l + 1
   		Data.l = s2 "PROCESSING WEIGHT("CPC.c.IMAGE.i.WEIGHT")",
   		            "CAPPED("word('NO YES',CPC.c.IMAGE.i.CAPPED+1)")"
			end
		end
	Data.0 = l
   return
    

SetTimer:
	Data.1 = 'Timer Event to close and reopen all logfiles'
	qCMD = .message~new(OpMgrQueue, 'QueueAOMrsQueue', 'I', OpMgrQueue~Name,,, Data., 'RESET')
	atMidnight = '00:00:00'
--	atMidnight = '20'
	Midnight = .alarm~new(atMidnight, qCMD)
	return


Halt:
Syntax:

	Midnight~cancel
	
 	Say 'Terminated by user interrupt'
	Condition.Type        = condition("c")                               
	Condition.Description = condition("d")                               
	Condition.State       = condition("s")                               
	Condition.Location    = SIGL                                         
	Condition.Source      = strip(sourceline(SIGL),"t")                  
                                                                     
	Say 'Invocation Mode' Mode                         
	Say 'Exception type' Condition.Type                
	Say 'Exception state' Condition.State              
	Say 'Source line #' Condition.Location             
	Say 'Source' Condition.Source                      

	return

::REQUIRES 'AOMRS.CLS'
::REQUIRES 'PARSE.CLS'
::REQUIRES 'HWMCA.CLS'


::CLASS OMParse SUBCLASS parse

::METHOD init

	expose GLB. HMC.

	GLB.TraceOpt = 'O'
	HMC.Name = ''
	self~init:super
	
::METHOD VerifyHMCName

	expose GLB. HMC.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argCPC
	
	HMC. = GetHMCConfig(argCPC)
	if HMC.Name = '' then do
		ValMsg = "Hardware Management Console or Service Element" argCPC "not defined in registry"
		return 4 ValMsg
		end
		
	return 0


::METHOD VerifyCPCName

	expose GLB. HMC.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argCPC
	
--	HMC. = GetHMCConfig(argCPC)
--	if HMC.HostName = '' then do
--		ValMsg = "HMC" argCPC "not defined in registry"
--		return 4 ValMsg
--		end
		
	if HMC.Name \= '' then do
   	hmc = .hwmca~new(HMC.HostName,,
   	                 HMC.CommunityName,,
   	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
   	                 HMC.ApiTimeOut,,
   	                 'NOTRACE')
   	RC = hmc~initialize
   	
   	ObjectId = hmc~GetObjectId(argCPC, 'HWMCA_CPC_OBJECT')
   	if ObjectId = 0 then do
   		ValMsg = "CPC Object" argCPC "not valid for console" 
   		return 4 ValMsg
   		end
   	hmc~terminate
   	end

	return 0


::METHOD VerifyLPARName

	expose GLB. HMC.

	RC = trace(GLB.TraceOpt)

	use arg PCL., x, argLPAR
	
	if HMC.Name \= '' then do
   	hmc = .hwmca~new(HMC.HostName,,
   	                 HMC.CommunityName,,
   	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
   	                 HMC.ApiTimeOut,,
   	                 'NOTRACE')
   	RC = hmc~initialize
   	if RC = 0 then do
   		-- verify LPAR name 
   		ImageObjects = hmc~GetCPCImageObjects
   		do i = 1 to words(ImageObjects)
   			ImageName = hmc~GetObjectName(word(ImageObjects, i))
   			if ImageName == argLPAR then return 0
   			if words(translate(ImageName, ' ', x'00')) = 2 then do
   				--
   				if word(ImageName,2) == argLPAR then return 0
   				end
   			end
   		ValMsg = "CPC Image Object" argLPAR "not valid for console" HMC.Name 
   		return 4 ValMsg
   		
   --		ObjectId = hmc~GetObjectId(argLPAR, 'HWMCA_CPC_IMAGE_OBJECT')
   --		if ObjectId = 0 then do
   --			ValMsg = "CPC Image Object" argLPAR "not valid for console" HMC.Name 
   --			return 4 ValMsg
   --			end
   		end
   	hmc~terminate
   	end

	return 0


::METHOD VerifyProfileName

	expose GLB. HMC.

	RC = trace(GLB.TraceOpt)

	use arg PCL., x, argProfile
	
	if HMC.Name \= '' then do
   	hmc = .hwmca~new(HMC.HostName,,
   	                 HMC.CommunityName,,
   	                 'HWMCA_EVENT_COMMAND_RESPONSE',,
   	                 HMC.ApiTimeOut,,
   	                 'NOTRACE')
   	RC = hmc~initialize
   	if RC = 0 then do
   		-- verify Profile name 
   --		ObjectId = hmc~GetObjectId(argProfile, 'HWMCA_ACT_PROFILE_LOAD', HMC.Name)
   		ObjectId = hmc~GetObjectId(argProfile, 'HWMCA_ACT_PROFILE_LOAD')
   		if ObjectId = 0 then do
   			ValMsg = "Load Activation Profile Object" argProfile "not found"
   			return 4 ValMsg
   			end
   		end
   	hmc~terminate
   	end

	return 0


::METHOD VerifyIOCDS

	expose GLB.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argIOCDS
	
	if argIOCDS~wordpos('ACTIVE A0 A1 A2 A3') > 0 then return 0

	return 4


::METHOD VerifyWEIGHT

	expose GLB.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argWEIGHT
	
	if argWEIGHT >= 1 & argWEIGHT <= 999 then return 0

	return 4


::METHOD VerifyIPLAddr

	expose GLB.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argIPLAddr
	
	if argIPLAddr = 'NEXT',
	 | argIPLAddr = 'LAST' then return 0

	if verify(argIPLAddr, '0123456789ABCDEF', 'Nomatch') > 0 then do
		return 4
		end
		
	return 0


::METHOD VerifyIPLParm

	expose GLB.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argIPLParm
	
	if argIPLParm = 'NEXT',
	 | argIPLParm = 'LAST' then return 0

	parse var argIPLParm IODF 5 LOAD 7 PROMPT 8 ALTNUC
	
	if verify(IODF, '0123456789ABCDEF', 'Nomatch') > 0 then do
		ValMsg = "Invalid IODF device number, enter hexdecimal device number"
		return 4 ValMsg
		end
	if verify(PROMPT, 'ACDMPST', 'Nomatch') > 0 then do
		ValMsg = "Invalid IMSI character '"pValue"', enter one of 'ACDMPST'"
		return 4 ValMsg
		end
	if verify(ALTNUC, '0123456789', 'Nomatch') > 0 then do
		ValMsg = "Invalid alternate nucleus id '"pValue"', enter one character in the range 0-9"
		return 4 ValMsg
		end
		
	return 0
