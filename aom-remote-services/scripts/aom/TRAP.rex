/* REXX */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

Registry = .WindowsRegistry~new
if Registry~InitCode \= 0 then do
   queue 'Windows Registry services failed'
   return 8
	end

GLB.RegistryKey = GetSettings('RegistryKey')
GLB.RegTrapKey = GLB.RegistryKey'\Traps\WTO'

--parse value SysTextScreensize() with rows cols

MAXRC = 0

mTrap = .PARSE~new
mTrap~rsvwd("Request prompt(Request) help('Type of Request, ADD, DELETE, ...')")
mTrap~name("ADD alias(DEFINE) subcmd(ADDCMD)")
mTrap~name("CHANGE alias(ALTER) subcmd(CHANGECMD)")
mTrap~name("DELETE subcmd(DELETECMD)")
mTrap~name("DISABLE subcmd(IDONLY)")
mTrap~name("ENABLE subcmd(IDONLY)")
mTrap~name("SHOW alias(DISPLAY) subcmd(SHOWCMD)")

mTrap~subf('ADDCMD')
mTrap~keywd('IDKEYWD default(IDENTIFIER)')
mTrap~name('IDENTIFIER subfield(IDFLD)')
mTrap~keywd('MASKKEYWD default(MASK)')
mTrap~name('MASK subfield(MASKFLD)')
mTrap~keywd('ACTIONKEYWD default(ACTION)')
mTrap~name('ACTION subfield(ACTIONFLD)')
mTrap~keywd('PARMKEYWD')
mTrap~name('PARM alias(PARAMETER) subfield(PARMFLD)')
mTrap~keywd('SYSIDKEYWD default(SYSID)')
mTrap~name('SYSID alias(SYSTEMS) subfield(SYSIDFLD)')
mTrap~keywd('STATUS default(ENABLE)')
mTrap~name('ENABLED')
mTrap~name('DISABLED')
mTrap~keywd('LOGOPTION default(NOLOG)')
mTrap~name('LOG')
mTrap~name('NOLOG')
mTrap~subf('IDFLD')
mTrap~ident("ID first(ALPHA) other(ANY) prompt('Trap Identifier') help('Name of Trap to add')")
mTrap~subf('ACTIONFLD')
mTrap~posit("ACTION QSTRING ASIS prompt('Action String') help('Action String to Execute if a Message matches a Trap')")
mTrap~subf('PARMFLD')
mTrap~posit("PARM QSTRING ASIS prompt('Parameter') help('Parameter to be passed')")
mTrap~subf('MASKFLD')
mTrap~posit("MASK QSTRING ASIS prompt('Mask Pattern') help('Mask Pattern to define')")
mTrap~subf('SYSIDFLD')
mTrap~ident("SYSID first(ALPHA) other(ANY) maxlen(8) LIST ASTERISK prompt('System Name') default('*') help('System Name where Trap should match')")

mTrap~subf('CHANGECMD')
mTrap~keywd('IDKEYWD default(IDENTIFIER)')
mTrap~name('IDENTIFIER subfield(IDFLD)')
mTrap~keywd('MASKKEYWD')
mTrap~name('MASK subfield(MASKFLD)')
mTrap~keywd('ACTIONKEYWD')
mTrap~name('ACTION subfield(ACTIONFLD)')
mTrap~keywd('PARMKEYWD')
mTrap~name('PARM alias(PARAMETER) subfield(PARMFLD)')
mTrap~keywd('SYSIDKEYWD')
mTrap~name('SYSID alias(SYSTEMS) subfield(SYSIDFLD)')
mTrap~keywd('STATUS default(ENABLE)')
mTrap~name('ENABLED')
mTrap~name('DISABLED')
mTrap~keywd('LOGOPTION')
mTrap~name('LOG')
mTrap~name('NOLOG')
mTrap~subf('IDFLD')
mTrap~ident("ID first(ALPHA) other(ANY) asterisk prompt('Trap Identifier') help('Name of Trap to change')")
mTrap~subf('ACTIONFLD')
mTrap~posit("ACTION QSTRING ASIS prompt('Action String') help('Action String to Execute if a Message matches a Trap')")
mTrap~subf('PARMFLD')
mTrap~posit("PARM QSTRING ASIS prompt('Parameter') help('Parameter to be passed')")
mTrap~subf('MASKFLD')
mTrap~posit("MASK QSTRING ASIS prompt('Mask Pattern') help('Mask Pattern to define')")
mTrap~subf('SYSIDFLD')
mTrap~ident("SYSID first(ALPHA) other(ANY) maxlen(8) LIST ASTERISK prompt('System Name') default('*') help('System Name where Trap should match')")

mTrap~subf('DELETECMD')
mTrap~keywd('IDKEYWD default(IDENTIFIER)')
mTrap~name('IDENTIFIER subfield(IDFLD)')
mTrap~keywd('STATUS')
mTrap~name('ENABLED')
mTrap~name('DISABLED')
mTrap~subf('IDFLD')
mTrap~ident("ID first(ALPHA) other(ANY) asterisk prompt('Trap Identifier') help('Name of Trap to delete')")

mTrap~subf('IDONLY')
mTrap~keywd('IDKEYWD default(IDENTIFIER)')
mTrap~name('IDENTIFIER subfield(IDFLD)')
mTrap~subf('IDFLD')
mTrap~ident("ID first(ALPHA) other(ANY) asterisk prompt('Trap Identifier') help('Name of Trap')")

mTrap~subf('SHOWCMD')
mTrap~keywd('IDKEYWD default(IDENTIFIER)')
mTrap~name('IDENTIFIER subfield(IDFLD)')
mTrap~keywd('STATUS')
mTrap~name('ENABLED')
mTrap~name('DISABLED')
mTrap~subf('IDFLD')
mTrap~ident("ID first(ALPHA) other(ANY) asterisk prompt('Trap Identifier') help('Name of Trap to display')")

mTrap~endp

mTrap~syntax("")
mTrap~syntax("  Syntax:")
mTrap~syntax("")
mTrap~syntax("  TRAP   ADD           ID (trap-id)")
mTrap~syntax("                       MASK ('mask string') ]")
mTrap~syntax("                       ACTION ('action') ]")
mTrap~syntax("                       PARM ('parm list') ]")
mTrap~syntax("                       SYSID (name, name, ..)")
mTrap~syntax("                     [ LOG | NOLOG ]")
mTrap~syntax("                     [ ENABLED | DISABLED ]")
mTrap~syntax("")
mTrap~syntax("         CHANGE        ID (trap-id)")
mTrap~syntax("                     [ MASK ('mask string') ]")
mTrap~syntax("                     [ ACTION ('action') ]")
mTrap~syntax("                     [ PARM ('parm list') ]")
mTrap~syntax("                     [ LOG | NOLOG ]")
mTrap~syntax("                     [ ENABLED | DISABLED ]")
mTrap~syntax("")
mTrap~syntax("         DELETE        ID (trap-id)")
mTrap~syntax("                     [ ENABLED | DISABLED ]")
mTrap~syntax("")
mTrap~syntax("         DISABLE       ID (trap-id)")
mTrap~syntax("")
mTrap~syntax("         ENABLE        ID (trap-id)")
mTrap~syntax("")
mTrap~syntax("         SHOW          ID (trap-id)")
mTrap~syntax("                     [ ENABLED | DISABLED ]")

--mTrap~PrintPDL
PDL. = mTrap~parse(arg(1), 'NOTRACE PROMPT MSG HELP')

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

--mTrap~PrintPCL('mTrap')

--TrapName = ''
--TrapAction = ''
--TrapMask = ''
--TrapStatus = ''


TrapRequest = PDL.REQUEST.DATA

select
   when TrapRequest = 'ADD' then do
		TrapName   = PDL.ID.DATA.1
		TrapMask   = PDL.MASK.DATA.1
		TrapAction = PDL.ACTION.DATA.1
		if min(wordpos('PRESENT', PDL.PARM.FLAGS),1)   then TrapParm   = PDL.PARM.DATA.1
		                                               else TrapParm   = ''
--		TrapParm   = PDL.PARM.DATA.1
		TrapSysid  = PDL.SYSID.DATA.1
		TrapStatus = PDL.STATUS.DATA
		TrapOption = PDL.LOGOPTION.DATA

      call AddTrap TrapName,,
                   TrapMask,,
                   TrapSysid,,
                   TrapAction,,
                   TrapParm,,
                   TrapStatus,,
                   TrapOption
      end

   when TrapRequest = 'CHANGE' then do
		TrapName   = PDL.ID.DATA.1
		if min(wordpos('PRESENT', PDL.MASK.FLAGS),1)  	  then TrapMask   = PDL.MASK.DATA.1
																		  else TrapMask   = .NIL
		if min(wordpos('PRESENT', PDL.ACTION.FLAGS),1) 	  then TrapAction = PDL.ACTION.DATA.1
		                                               	  else TrapAction = .NIL
		if min(wordpos('PRESENT', PDL.PARM.FLAGS),1)   	  then TrapParm   = PDL.PARM.DATA.1
		                                               	  else TrapParm   = .NIL
		if min(wordpos('PRESENT', PDL.SYSID.FLAGS),1)  	  then TrapSysid  = PDL.SYSID.DATA.1
		                                               	  else TrapSysid  = .NIL
		if min(wordpos('PRESENT', PDL.STATUS.FLAGS),1) 	  then TrapStatus = PDL.STATUS.DATA
		                                               	  else TrapStatus = ''
		if min(wordpos('PRESENT', PDL.LOGOPTION.FLAGS),1) then TrapOption = PDL.LOGOPTION.DATA
		                                                  else TrapOption = ''
      call DoTraps TrapName TrapStatus,,
      				 left(TrapRequest, 3),,
      				 TrapMask,,
      				 TrapSysid,,
      				 TrapAction,,
      				 TrapParm,,
      				 TrapStatus,,
      				 TrapOption
      end

   when TrapRequest = 'DELETE' then do
		TrapName   = PDL.ID.DATA.1
		if min(wordpos('PRESENT', PDL.STATUS.FLAGS),1) then TrapStatus = PDL.STATUS.DATA
		                                               else TrapStatus = ''
      call DoTraps TrapName TrapStatus, left(TrapRequest, 3)
      end

   when TrapRequest = 'DISABLE' then do
		TrapName   = PDL.ID.DATA.1
      call DoTraps TrapName, left(TrapRequest, 3)
      end

   when TrapRequest = 'ENABLE' then do
		TrapName   = PDL.ID.DATA.1
      call DoTraps TrapName, left(TrapRequest, 3)
      end

   when TrapRequest = 'SHOW' then do
		TrapName   = PDL.ID.DATA.1
		if min(wordpos('PRESENT', PDL.STATUS.FLAGS),1) then TrapStatus = PDL.STATUS.DATA
		                                               else TrapStatus = ''
      call DoTraps TrapName TrapStatus, left(TrapRequest, 3)
      end
      
   otherwise
   end

--line.0 = queued()
--do i = 1 to line.0
--   parse pull line.i
--   end
--
--if TRXid~Mode = 'SUBROUTINE' then do
--   say
--   do i = 1 to line.0
--      say line.i
--      if i // rows = 0 then do
--         say '***'
--         parse pull
--         rc = SysCls()
--         end
--      end
--   end
--
--if TRXid~Mode = 'FUNCTION' then do
--   do i = 1 to line.0
--		say line.i
--		end
--   end

return MAXRC


AddTrap: procedure expose Registry GLB.

   parse arg TrapName, TrapMask, TrapSysid, TrapAction, TrapParm, TrapStatus, TrapOption

	if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
	 	hTraps = Registry~Current_Key
		call SetEnumValue
	 	if Registry~open(, TrapName) = 0 then do
	 		Registry~create(, TrapName)
			TrapName = Translate(TrapName)
			TrapDate = substr(date('S'),1,4)'.'right(date('D'),3,'0')
   		TrapTime = time()

			Registry~setvalue(, 'Mask', TrapMask)
			Registry~setvalue(, 'Sysid', TrapSysid)
			Registry~setvalue(, 'Status', TrapStatus)
			Registry~setvalue(, 'Option', TrapOption)
			Registry~setvalue(, 'Action', TrapAction)
			Registry~setvalue(, 'Parm', TrapParm)
			Registry~setvalue(, 'Date', TrapDate)
			Registry~setvalue(, 'Time', TrapTime)
			call GetTrapData
			Registry~close
  			end
  		else do
	      say 'Trap' TrapName 'already exists'
      	return 8
  			end
		end
	else do
	   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
     	return 8
  		end

   return 0


DoTraps: procedure expose Registry GLB.

   parse arg Pattern Status, Action, TrapMask, TrapSysid, TrapAction, TrapParm, TrapStatus, TrapOption

	select
		when Action = 'CHA' then do
			action.ok = 'changed'
			action.proc = 'CHANGETRAP'
			end
		when Action = 'DEL' then do
			action.ok = 'deleted'
			action.proc = 'DELETETRAP'
			end
		when Action = 'DIS' then do
			action.ok = 'disabled'
			action.proc = 'XABLETRAP'
			end
		when Action = 'ENA' then do
			action.ok = 'enabled'
			action.proc = 'XABLETRAP'
			end
		when Action = 'SHO' then do
			action.ok = 'shown'
			action.proc = 'SHOWTRAP'
			end
		otherwise
		end

   if verify(Pattern,'*','M') = 0 then do
		call (action.proc) Pattern Status, Action, TrapMask, TrapSysid, TrapAction, TrapParm, TrapStatus, TrapOption
      end
   else do
      id = 0
		if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
		 	hTraps = Registry~Current_Key
		 	Registry~list(, Trap.)
		 	do i over Trap.
				a = verify(Pattern,'*','M')
				m = compare(Trap.i,Pattern)
				if m = a then do
					call (action.proc) Trap.i Status, Action, TrapMask, TrapSysid, TrapAction, TrapParm, TrapStatus, TrapOption
					if RESULT = 0 then id = id + 1
					end
				end
			say id 'Trap(s)' action.ok
	 		end
		else do
		   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
   	  	return 8
  			end
  		end

   return


CHANGETRAP: procedure expose Registry GLB.

   parse arg TrapName TrapStatus, Action, TrapMask, TrapSysid, TrapAction, TrapParm, ., TrapOption

	if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
 		hTraps = Registry~Current_Key
		call SetEnumValue
	 	if Registry~open(, TrapName) \= 0 then do
			Status. = Registry~getvalue(, 'Status')
		   if TrapStatus \= '' then do
		      if TrapStatus \= Status.Data then return
		      end
			if TrapSysid  \= .NIL then Registry~setvalue(, 'Sysid', TrapSysid)
			if TrapOption \= .NIL then Registry~setvalue(, 'Option', TrapOption)
			if TrapAction \= .NIL then Registry~setvalue(, 'Action', TrapAction)
			if TrapParm   \= .NIL then Registry~setvalue(, 'Parm', TrapParm)
			if TrapMask   \= .NIL then Registry~setvalue(, 'Mask', TrapMask)
			call GetTrapData
  			end
  		else do
	      say 'Trap' TrapName 'not found'
      	return 8
  			end
		end
	else do
	   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
     	return 8
  		end
		
   return 0


XABLETRAP: procedure expose Registry GLB.

   parse arg TrapName ., Action, .

	select
		when Action = 'ENA' then action.ok = 'enabled'
		when Action = 'DIS' then action.ok = 'disabled'
		end
		
	TrapStatus = action.ok~translate

	if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
 		hTraps = Registry~Current_Key
		call SetEnumValue
	 	if Registry~open(, TrapName) \= 0 then do
	 		hTrap = Registry~Current_Key
			Registry~setvalue(, 'Status', TrapStatus)
			say 'Trap' TrapName action.ok
  			end
  		else do
	      say 'Trap' TrapName 'not found'
      	return 8
  			end
		end
	else do
	   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
     	return 8
  		end
		
   return 0


SHOWTRAP: procedure expose Registry GLB.

   parse arg TrapName Status, Action, TrapMask, TrapSysid, TrapAction, TrapParm, .

	if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
 		hTraps = Registry~Current_Key
	 	if Registry~open(, TrapName) \= 0 then do
			Status. = Registry~getvalue(, 'Status')
		   if Status \= '' then do
		      if Status \= Status.Data then return
		      end
			call GetTrapData
  			end
  		else do
	      say 'Trap' TrapName 'not found'
      	return 8
  			end
		end
	else do
	   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
     	return 8
  		end
		
   return 0


DELETETRAP: procedure expose Registry GLB.

   parse arg TrapName Status, .

	if Registry~open(Registry~Local_Machine, GLB.RegTrapKey) \= 0 then do
 		hTraps = Registry~Current_Key
		call SetEnumValue
	 	if Registry~open(, TrapName) \= 0 then do
	 		hTrap = Registry~Current_Key
			if Status \= '' then do
				Status. = Registry~getvalue(, 'Status')
				if Status. = 'RETSTEM.' then do
					if Status.Data = Status then do
						Registry~delete(hTraps, TrapName)
						say 'Trap' TrapName 'deleted'
						end
					else do
						say 'Trap' TrapName 'not deleted, Status is' Status.Data
 						end
					end
 				end
			else do
				Registry~delete(hTraps, TrapName)
--			 	Registry~flush(hTraps)
            say 'Trap' TrapName 'deleted'
            end
  			end
  		else do
	      say 'Trap' TrapName 'not found'
      	return 8
  			end
		end
	else do
	   say 'Registry key \\HKEY_LOCAL_MACHINE\'GLB.RegTrapKey 'not found:'
     	return 8
  		end
		
   return 0


GetTrapData:

	Sysid.  = Registry~getvalue(, 'Sysid')
	Status. = Registry~getvalue(, 'Status')
	Option. = Registry~getvalue(, 'Option')
	Action. = Registry~getvalue(, 'Action')
	Parm.   = Registry~getvalue(, 'Parm')
	Date.   = Registry~getvalue(, 'Date')
	Mask.   = Registry~getvalue(, 'Mask')
	Time.   = Registry~getvalue(, 'Time')

	say 'TRAP Name('TrapName') Status('Status.Data') Option('Option.Data')',
         'Date('Date.Data') Time('Time.Data')'
	say '    Sysid('Sysid.Data')'
	say '     Mask('Mask.Data')'
	say '   Action('Action.Data') Parm('Parm.Data')'
	say ' '
	return


SetEnumValue:
	Enum. = Registry~getvalue(hTraps, 'Enum')
	if Enum.Data = 999999999 then Enum.Data = 1
									 else Enum.Data = Enum.Data+1
	Registry~setvalue(hTraps, 'Enum', Enum.Data)
	return


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'PARSE.CLS'
