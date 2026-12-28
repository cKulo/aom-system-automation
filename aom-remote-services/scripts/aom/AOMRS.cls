/* REXX */

If RxFuncQuery('SysLoadFuncs') then do
   RC = RxFuncAdd('SysLoadFuncs', 'REXXUTIL', 'SysLoadFuncs')
	call SysLoadFuncs 
	end

AOASCII  = "202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f404142434445464748494a4b4c4d4e4f505152535455565758595a5b5c5d5e5f606162636465666768696a6b6c6d6e6f707172737475767778797a7b7c7d7e7f"
AOEBCDIC = "404f7f7b5b6c507d4d5d5c4e6b604b61f0f1f2f3f4f5f6f7f8f97a5e4c7e6e6fb5c1c2c3c4c5c6c7c8c9d1d2d3d4d5d6d7d8d9e2e3e4e5e6e7e8e963ecfc5f6d79818283848586878889919293949596979899a2a3a4a5a6a7a8a943bbdc5907"
parse value shrvget('LOCAL', 'AOASCII') with RC AOASCII
if RC = 0 then do
--	say "AOASCII is undefined, using internal translate table"
	end

parse value shrvget('LOCAL', 'AOEBCDIC') with RC AOEBCDIC
if RC = 0 then do
--	say "AOEBCDIC is undefined, using internal translate table"
	end

.LOCAL["AOMRS.Env"] = .directory~new
.LOCAL["AOMRS.Env"]["AOASCII"] = AOASCII~strip~x2c
.LOCAL["AOMRS.Env"]["AOEBCDIC"] = AOEBCDIC~strip~x2c

::REQUIRES "WINSYSTM.CLS"
--::REQUIRES "RXREGEXP.CLS"  /* required for match() version 3  */
::REQUIRES "AOMRSlocal.CLS"



::ROUTINE GetRunTimeOptions PUBLIC
	use arg argKey, argValue
	
	p = .AOMrsRegistry~new
	if p~InitCode = 0 then do
		if arg() = 1 then retValue = p~GetRunTimeOptions(argKey,)
		else retValue = p~GetRunTimeOptions(argKey, argValue)
		p~close
		end
	drop p
	return retValue

	
::ROUTINE GetSettings PUBLIC
	use arg argValue
	
	p = .AOMrsRegistry~new
	if p~InitCode = 0 then do
		retValue = p~GetSettings(argValue)
		p~close
		end
	else do
		say 'GetSettings routine failed accessing the windows registry for key' argValue
		return
		end
	drop p
	return retValue

::ROUTINE BuildFileName PUBLIC
	use arg FileName, D, P, N, Q, T, E

	F = N || E

	FileName = changestr('%d', FileName, D)
	FileName = changestr('%p', FileName, P)
	FileName = changestr('%f', FileName, F)
	FileName = changestr('%n', FileName, N)
	FileName = changestr('%e', FileName, E)
	FileName = changestr('%q', FileName, Q)
	FileName = changestr('%t', FileName, T)

	return FileName


::ROUTINE SearchFile PUBLIC

	use arg FileName

	parse var FileName Name '.' Ext

	if Ext = '' then do
		FullFileName = SysSearchPath('PATH', FileName'.EXE')
		if FullFileName = '' then  
		FullFileName = SysSearchPath('PATH', FileName'.COM')
		if FullFileName = '' then  
		FullFileName = SysSearchPath('PATH', FileName'.CMD')
		if FullFileName = '' then  
		FullFileName = SysSearchPath('PATH', FileName'.REX')
		if FullFileName = '' then  
		FullFileName = SysSearchPath('PATH', FileName'.BAT')
		end
	else do
		FullFileName = SysSearchPath('PATH', FileName)
		end

	return FullFileName
	

::ROUTINE CreateQueue PUBLIC
	
	use arg QueueName, EchoMode

	if arg(2, 'Exists') then do
		select
			when   'ECHO'~abbrev(EchoMode) then Echo = .TRUE
			when 'NOECHO'~abbrev(EchoMode) then Echo = .FALSE
			otherwise
			Echo = .TRUE
			end
		end
   else Echo = .TRUE

   if arg(1,'Omitted') then do
	   AssignedQueueName = RxQueue('Create')
   	if Echo then say '    Queue' AssignedQueueName 'created'
	   end

   else do
   	
   	AssignedQueueName = RxQueue('Create', QueueName)
   	if AssignedQueueName >< QueueName then do
   		if Echo then say '    Queue' QueueName 'already exists'
   		rc = RxQueue('Delete', AssignedQueueName)
   		AssignedQueueName = QueueName
   		end
   	else do
   		if Echo then say '    Queue' AssignedQueueName 'created'
   		end
   	end

	return AssignedQueueName


::ROUTINE GetDate PUBLIC

	yyyymmdd = date('S')
	yyyy = left(yyyymmdd,4)
	yyyymmdd = insert('-', yyyymmdd, 4)             /* 'yyyy-mmdd' */  
	yyyymmdd = insert('-', yyyymmdd, 7)             /* 'yyyy-mm-dd' */  
	ddd = date('D')
--	return yyyymmdd '('yyyy'.'ddd')'
	return AODATE() '('AOJDATE()')'
	
	
::ROUTINE AOJDATE PUBLIC
	return substr(date('S'),1,4)'.'right(date('D'),3,'0')


::ROUTINE AODATE PUBLIC
	yyyymmdd = date('S')
	yyyymmdd = insert('-', yyyymmdd, 4)             /* 'yyyy-mmdd' */  
	yyyymmdd = insert('-', yyyymmdd, 7)             /* 'yyyy-mm-dd' */  
	return yyyymmdd


::ROUTINE AOTIME PUBLIC
	return time('L')~left(11)~translate(':','.')


::ROUTINE match PUBLIC

	use arg Text, Pattern
	V = '2'

	if V = '1' then do
--
--  Supports only one '*' in the Pattern
--
--    *  ..... matches any character zero or more times
--
--
		a = verify(Pattern, '*', 'M')
		m = compare(Pattern, Text)
		if m = a then return 1
		end

	if V = '2' then do
--
--  Supports pattern of any length with one or more occurences of the
--  special characters * % # §
--
--    *  ..... matches any character zero or more times
--    %  ..... matches any character one time
--    #  ..... matches one character in the range 0 -9
--    §  ..... matches one character in the range A-Z, a-z
--
--    A blank in the pattern matches any number of blanks !!!
--  

		if length(Text) = 0 then return 0
		Pattern = strip(Pattern, 'L')
		do until length(Pattern) = 0

			if Pattern == '*' then return 1
			p = pos(' ', Pattern)
			if p = 1 then p = min(length(Pattern), wordindex(Pattern,1) + length(word(Pattern,1)))
			if p = 0 then p = length(Pattern)
			Token = left(Pattern,p)

			p = compare(Token, Text)
			l = length(Token)

			select
				when p = 0 then do
					Text = substr(Text, l+1)
					Pattern = substr(Pattern, l+1)
					end
				when p > l then do
					Text = substr(Text, l+1)
					Pattern = substr(Pattern, l+1)
					end
				when substr(Pattern, p, 1) = '*' then do
					Pattern = substr(Pattern, p+1)
					if length(Pattern) = 0 then return 1
					if p > 1 then Text = substr(Text, p)

					p = pos(' ', Pattern)
					Token = substr(Pattern,1,p)

					p = pos(Token, Text)
					if p = 0 then return 0
					l = length(Token)
					Pattern = substr(Pattern, l+1)
					Text = substr(Text, p + l)
					end
				when substr(Pattern, p, 1) = '%' then do
					Text = substr(Text, p+1)
					Pattern = substr(Pattern, p+1)
					end
				when substr(Pattern, p, 1) = '#' then do
					if verify(substr(Text, p, 1), '0123456789') > 0 then return 0
					Text = substr(Text, p+1)
					Pattern = substr(Pattern, p+1)
					end
				when substr(Pattern, p, 1) = '§' then do
					if verify(substr(Text, p, 1), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' || ,
                                          	'abcdefghijklmnopqrstuvwxyz') > 0 then return 0
					Text = substr(Text, p+1)
					Pattern = substr(Pattern, p+1)
					end
				when p = 1 & left(Text, 1) = ' ' then do
					Text = strip(Text,'L')
					end
				when substr(Text, p, 1) = ' ' then do
					if left(Token,1) = ' ' then return 0
					Text = substr(Text, p+1)
					Pattern = substr(Pattern, p)
					end
				otherwise
				return 0
				end
			end
		end

	if V = '3' then do
--
--  Uses the new RegularExpressions CLASS of ObjectREXX Version 2.1.1
--  This class provides support for regular expressions. A regular
--  expression is a pattern you can use to match strings against.
--  
--  Here is a description of the syntax:
--  
--  |    OR operator between the left and right expression
--  ?    Matches any single character
--  *    Matches the previous expression zero or more times
--  +    Matches the previous expression one or more times
--  \    "Escape" symbol: use the next character literally
--  ()   Expression in parenthesis (use where needed)
--  {n}  Matches previous expression n times (n>1)
--  []   Set definition: matches any single character out of the defined
--       set.
--       A '^' right after the opening bracket means that none of the
--       following characters should be matched.
--       A '-' (if not used with '\') defines a range between the last
--       specified character and the one following '-'. If it is the
--       first character in the set definition, it is used literally.
--  
--  The following symbolic names (all starting and ending with ':') can
--  be used to abbreviate common sets:
--  
--  :ALPHA:        Characters in the range A-Z and a-z
--  :LOWER:        Characters in the range a-z
--  :UPPER:        Characters in the range A-Z
--  :DIGIT:        Characters in the range 0-9
--  :ALNUM:        Characters in :DIGIT: and :ALPHA:
--  :XDIGIT:       Characters in :DIGIT:, A-F and a-f
--  :BLANK:        Space and tab characters
--  :SPACE:        Characters '09'x to '0D'x and space
--  :CNTRL:        Characters '00'x to '1F'x and '7F'x
--  :PRINT:        Characters in the range '20'x to '7E'x
--  :GRAPH:        Characters in :PRINT: without space
--  :PUNCT:        All :PRINT: characters without space and not
--                 in :ALNUM:
--  
--  
--  Examples:
--  
--       "(Hi|Hello) World"      Matches "Hi World" and
--                               "Hello World".
--       "file.???"              Matches any file with three
--                               characters after '.'
--       "file.?{3}"             Same as above.
--       "a *b"                  Matches all strings that begin with
--                               'a' and end with 'b' and have an
--                               arbitrary number of spaces in between
--                               both.
--       "a +b"                  Same as above, but at least one space
--                               must be present.
--       "file.[bd]at"           Matches "file.bat" and "file.dat".
--       "[A-Za-z]+"             Matches any string containing only
--                               letters.
--       "[:ALPHA:]+"            Same as above, using symbolic names.
--       "[^0-9]*"               Matches any string containing no
--                               numbers, including the empty string.
--       "[:DIGIT::LOWER:]"      A single character, either a digit or
--                               a lower case character.
--       "This is (very )+nice." Matches all strings with one or more
--                               occurrences of "very " between
--                               "This is " and "nice.".

		m = .RegularExpression~new(Pattern, 'MINIMAL')
		return m~match(Text)
		end

	return 0
	

::ROUTINE SortIndex PUBLIC
	
	use arg Object

	select 
		when Object~defaultname = 'a Stem' then do
			Array = Object~makearray
			aSupp = Array~SUPPLIER
			end
		when Object~defaultname = 'an Array' then do
			aSupp = Object~supplier
			end
		otherwise
		raise syntax 44.1 array ( 'SortIndex' )
		end
		
	sortedList = .list~NEW
	do while aSupp~AVAILABLE
   	p = sortedList~First
   	lSupp = sortedList~SUPPLIER
   	do while lSupp~AVAILABLE
   		if aSupp~ITEM < lSupp~ITEM then do
   			p = sortedList~PREVIOUS(lSupp~INDEX)
   			leave
   			end
   		p = lSupp~INDEX
   		lSupp~NEXT
   		end
   	sortedList~insert(aSupp~ITEM, p)
		aSupp~NEXT
		end
	return sortedList~SUPPLIER


::ROUTINE SignalAOMrsEvent PUBLIC

	use arg argMSGID, argAOHMCNM, argAOOBJNM, argAOOBJID, argAOOBJTYP, argAOTEXT
	
   if arg() < 1 then raise syntax 40.3 array ( 'SignalAOMrsEvent', '6' )
   if arg() > 6 then raise syntax 40.4 array ( 'SignalAOMrsEvent', '6' )

	QueueName = GetSettings('RexxQueuePrefix')'EVENTS'
	RC = CreateQueue(QueueName, 'NOECHO')
   
	AORXQNM  = QueueName
   AOMSGID  = argMSGID || '.' || date('S')||time('L')~translate('  ',':.')~space(0)
   AOTTYPE  = 'WTO'
   AOREPID  = ''
   AODATE   = AOJDATE()
   AOTIME   = AOTIME()
   AOHMCNM  = argAOHMCNM
   AOOBJNM  = argAOOBJNM
   AOOBJID  = argAOOBJID
   AOOBJTYP = argAOOBJTYP
   AOALARM  = 0
   AOPRTY   = 0
   AOHELD   = 0
   AOMSGBC  = 1
   AOPROMPT = 0
   AOSYSID  = ''
   AOREFRSH = 0
   AOTEXT.0 = 1
   AOTEXT   = argAOTEXT

	HT = '09'x

   previousQueueName = rxqueue("Set", QueueName)

	QueueMsg =     HT ||,
		AORXQNM  || HT ||, 
		AOMSGID  || HT ||, 
		AOTTYPE  || HT ||,
		AOREPID  || HT ||,
		AODATE   || HT ||,
		AOTIME   || HT ||,
		AOHMCNM  || HT ||,
		AOOBJNM  || HT ||,
		AOOBJID  || HT ||,
		AOOBJTYP || HT ||,
		AOALARM  || HT ||,
		AOPRTY   || HT ||,
		AOHELD   || HT ||,
		AOMSGBC  || HT ||,
		AOPROMPT || HT ||,
		AOSYSID  || HT ||,
		AOREFRSH || HT ||,
		AOTEXT.0 || HT ||,
		AOTEXT   || HT
	queue QueueMsg
   previousQueueName = rxqueue("Set", previousQueueName)
   return 0


::ROUTINE GetHMCConfig PUBLIC
	
	parse arg argHMC

	p = .AOMrsRegistry~new
	if p~InitCode \= 0 then return 8
	HMC. = p~GetHMCConfig(argHMC)
	p~close
	return HMC.


::ROUTINE RequestDispMutexSem PUBLIC

   winmgr = .WindowsManager~new
   
   MutexSemName = winmgr~ConsoleTitle~left(63)
	MutexSemHandle = SysOpenMutexSem(MutexSemName)
	
   if MutexSemHandle \= 0 then do
      RC = SysRequestMutexSem(MutexSemHandle,1)
   	if RC = 0 | RC = 128 then return 1
   	                     else return 0
      end

   return 2


::ROUTINE SetMIBs PUBLIC
	
	use arg argHMC, MIB.
	
	p = .AOMrsRegistry~new
	if p~InitCode \= 0 then return 8
	p~SetMIBs(argHMC, MIB.)
	p~close
	return 0



::ROUTINE shrvputm PUBLIC
	
	use arg PoolId, StemName, Stem.

	p = .shrvpool~new(PoolId)
	if p~InitCode \= 0 then return 0
	do i over Stem.
		if p~shrvput(value(Stemname || i), Stem.i) = 0 then return 0
		end
	p~close
	return 1
	

::ROUTINE shrvput PUBLIC
	
	parse arg PoolId, VarName, VarValue

	p = .shrvpool~new(PoolId)
	if p~InitCode \= 0 then return 0
	if p~shrvput(VarName, VarValue) = 0 then return 0
	p~close
	return 1
	

::ROUTINE shrvget PUBLIC

	parse arg PoolId, VarName

	p = .shrvpool~new(PoolId)
	if p~InitCode \= 0 then return 0
	VarValue = p~shrvget(VarName)
	p~close
	drop p
	return VarValue


::ROUTINE shrvdel PUBLIC

	parse arg PoolId, VarName

	p = .shrvpool~new(PoolId)
	if p~InitCode \= 0 then return 0
	if p~shrvdel(VarName) = 0 then return 0
	p~close
	return 1
	


::ROUTINE shrvlst PUBLIC

	parse arg PoolId VarName .

	if PoolId = '' then PoolId = '*'
	if VarName = '' then VarName = '*'

	p = .shrvpool~new()
	if p~InitCode \= 0 then return

	if p~open \= 0 then do
		hShrVar = p~Current_Key
		a = verify(PoolId, '*', 'M')
	 	if a > 0 then do
	 		p~list(, Key.)
			do iKey over Key.
				m = compare(translate(PoolId), translate(Key.iKey))
				if m = a then do
					if p~open(hShrVar, Key.iKey) \= 0 then do
						call ListValues Key.iKey VarName
						end
					end
				end
			end
		else do
			ValidPoolId = p~VerifyPoolId(PoolId)
			if ValidPoolId \= PoolId then do
				say 'Invalid Pool Identifier, changed to' ValidPoolId
				say
				end
			if p~open(hShrVar, ValidPoolId) \= 0 then do
				call ListValues ValidPoolId VarName
				end
			end
		end

	return


::ROUTINE DumpData PUBLIC

	use arg  prefix, data, LineLength

	if arg() > 3 then raise syntax 93.902 array ( '0-3' )
	if arg(3,'Exists') & arg(3)~length > 0 then do
		i = LineLength~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Line Length', LineLength~substr(i,1))
		end
	else LineLength = 125

	pblank = ' '~copies(prefix~length)
	x = data~c2x
	x1 = ''
	x2 = ''
	do xi = 1 to x~length by 2
		x1 = x1 || x~substr(xi,1)
		x2 = x2 || x~substr(xi+1,1)
		end
	s = 1
	l = Linelength - prefix~length - 1
	do until s > data~length
	   if s + l > data~length then l = data~length - s + 1
		say prefix data~substr(s, l)~translate(copies('?', 32) || xrange('20'x, 'ff'x))
		if s = 1 then do
			prefix = '(cont.)'~right(prefix~length)
			end
		say pblank x1~substr(s, l)
		say pblank x2~substr(s, l)
		say ' '
		s = s + l
		end
	
	return
	


ListValues: procedure expose p

	parse arg PoolId VarName
	
	a = verify(VarName, '*', 'M')
 	if a > 0 then do
	 	Key. = p~query()
	 	p~listvalues(, Var.)
		do i = 1 to Key.values
			m = compare(translate(VarName), translate(Var.i.Name))
			if m = a then do
				call ListValue PoolId Var.i.Name Var.i.Data
				end
			end
		end
	else do
		Value. = p~getvalue(, VarName)
		if Value. = "RETSTEM." then do
			call ListValue PoolId VarName Value.Data
			end
		end

	return


ListValue: procedure

	parse arg PoolId VarName VarValue
	
	say left(PoolId, 20) left(VarName, 20),
       'Len='Left(length(VarValue),4) '>'VarValue'<'

	return

::ROUTINE glbvget PUBLIC
	parse arg Token

--	if Token \= '' & verify(Token, '0123456789') = 0 then do
	parse value SHRVGET('MATCH', Token) with vRC AO.MATENT
	if vRC = 1 then do
		AO.RC = vRC
		parse value AO.MATENT with,
						HT +1,
						AO.TRAP   (HT),
						AO.RXQNM  (HT),
						AO.MSGID  (HT),
         	   	AO.TTYPE  (HT),
            		AO.REPID  (HT),
            		AO.DATE   (HT),
            		AO.TIME   (HT),
            		AO.HMCNM  (HT),
            		AO.OBJNM  (HT),
            		AO.OBJID  (HT),
            		AO.OBJTYP (HT),
	            	AO.ALARM  (HT),
            		AO.PRTY   (HT),
	            	AO.HELD   (HT),
	            	AO.MSGBC  (HT),
            		AO.PROMPT (HT),
            		AO.SYSID  (HT),
            		AO.REFRSH (HT),
            		AO.TEXT.0 (HT),
            		AO.TEXT   (HT)
		CRLF = '0D0A'x
		MlWto = AO.TEXT
		do i = 1 to AO.TEXT.0
		   parse var MlWto AO.TEXT.i (CRLF) MlWto
   		if left(AO.TEXT.i,1) = '' then AO.TEXT.i = substr(AO.TEXT.i,2)
			end
		call SHRVDEL 'MATCH', Token
		end
	else do
		AO.RC     = 8
		AO.MATENT = ''
		AO.TRAP   = ''
		AO.RXQNM  = ''
		AO.MSGID  = ''
		AO.TTYPE  = 'CMD'
		AO.REPID  = ''
		AO.DATE   = substr(date('S'),1,4)right(date('D'),3,'0')
		AO.TIME   = translate(time(),'.',':')
		AO.HMCNM  = ''
		AO.OBJNM  = ''
		AO.OBJID  = ''
		AO.OBJTYP = ''
		AO.ALARM  = ''
		AO.PRTY   = ''
		AO.HELD   = ''
		AO.MSGBC  = ''
		AO.PROMPT = ''
		AO.SYSID  = ''
		AO.REFRSH = ''
		AO.TEXT.0 = 0
		AO.TEXT   = ''
		end

	return AO.


::ROUTINE IssuePagingRequest PUBLIC

	use arg argTRXid, argId, argMsg

	if arg(2,'Omitted') then argId = '06648152816'

   QueueName = GetSettings('RexxQueuePrefix')'SNPP'
   
	MyQueue = .AOMrsQueue~new(argTRXid,)
   Data.1 = argId argMsg
	MyQueue~QueueAOMrsQueue(QueueName, 0, MyQueue~Name, Data.)
   q. = MyQueue~PullAOMrsQueue(30, 'Message has been queued, no confirmation received !')
   drop MyQueue
   return q.

::ROUTINE PutTrapData PUBLIC

	use arg TRXid, AO.,
	
	say copies('-',80)
	say 'Runing' TRXid~Name Token
	say "AOTRAP     :" AO.TRAP
	say "AORXQNM    :" AO.RXQNM
	say "AOMSGID    :" AO.MSGID
	say "AOTTYPE    :" AO.TTYPE
	say "AOREPID    :" AO.REPID
	say "AODATE     :" AO.DATE
	say "AOTIME     :" AO.TIME
	say "AOHMCNM    :" AO.HMCNM
	say "AOOBJNM    :" AO.OBJNM
	say "AOOBJID    :" AO.OBJID
	say "AOOBJTYP   :" AO.OBJTYP
	say "AOALARM    :" AO.ALARM
	say "AOPRTY     :" AO.PRTY
	say "AOHELD     :" AO.HELD
	say "AOMSGBC    :" AO.MSGBC
	say "AOPROMPT   :" AO.PROMPT
	say "AOSYSID    :" AO.SYSID
	say "AOREFRSH   :" AO.REFRSH
	say "AOTEXT.0   :" AO.TEXT.0
	do i = 1 to AO.TEXT.0
	   say left("AOTEXT."i,11)":" AO.TEXT.i
	   end
	return
	
	
::ROUTINE c2MIB PUBLIC

	parse arg c

	numeric DIGITS 12

	octet = c~substr(1,1)~c2d
	select 
		when octet <= 39 then MIB = '0.'octet
		when octet <= 79 then MIB = '1.'octet-40
		when octet >= 80 then MIB = '2.'octet-80
		end

	integer = ''
	do i = 2 to c~length
		octet = c~substr(i,1)~c2d
		if octet < 128 then do
			if integer = '' then MIB = MIB'.'octet
   		else do
   			integer = integer || octet~d2x(2)~x2b~substr(2)
   			MIB = MIB'.'integer~b2x~x2d
   			integer = ''
   			end
			end
		else integer = integer || octet~d2x(2)~x2b~substr(2)
		end

	return MIB


::ROUTINE a2e PUBLIC
	use arg String
	return String~translate(.LOCAL["AOMRS.Env"]["AOEBCDIC"], .LOCAL["AOMRS.Env"]["AOASCII"])


::ROUTINE e2a PUBLIC
	use arg String
	return String~translate(.LOCAL["AOMRS.Env"]["AOASCII"], .LOCAL["AOMRS.Env"]["AOEBCDIC"])

::ROUTINE zquote PUBLIC
	use arg String
	n = pos("'", String)
	do while n > 0
		String = insert("'", String, n)
		n = pos("'", String, n+2)
		end
	return String


::ROUTINE Queue2Speaker PUBLIC

	use arg LocalQueue, Text
	Data.0 = 1
	Data.1 = Text
	QueueName = GetSettings('RexxQueuePrefix')'SPEAKER'
	LocalQueue~QueueAOMrsQueue(QueueName, 0, , Data.)
	
	return 0
	

::CLASS AOMrsTRX PUBLIC

::METHOD Environment		ATTRIBUTE
::METHOD Mode				ATTRIBUTE
::METHOD Path				ATTRIBUTE
::METHOD Exec				ATTRIBUTE
::METHOD Name				ATTRIBUTE
::METHOD TraceOpt			ATTRIBUTE
::METHOD ErrorDest		ATTRIBUTE
::METHOD OutputDest		ATTRIBUTE
::METHOD defaultname		ATTRIBUTE


::METHOD init

	expose GLB.
	self~defaultname = 'The AOMrsTRX class'

	GLB.TraceOpt = 'o'
	RC = trace(GLB.TraceOpt)
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
--		RC = trace(GLB.TraceOpt)
--		end

	use arg Src, pctQ, Options

	parse var Src Environment Mode Path
	self~Environment = Environment~translate
	self~Mode = Mode~translate
	self~Path = filespec('path',Path)
	self~Exec = filespec('name',Path)~translate
	self~Name = left(self~Exec, min(lastpos('.',self~Exec)-1, length(self~Exec)))~translate

	pctD = 'C:'
	pctP = 'C:\Program Files\AOM Remote Services\Logs\'
	pctN = self~Name
	if arg(2,'Omitted') then pctQ = ''
	                    else pctQ = pctQ~translate('_________','\/:*?"<>|')
	
  	self~TraceOpt = 'o'
  	self~ErrorDest = pctP || self~Name'.error.log'
  	self~OutputDest = pctP || self~Name'.log'
  	self~TraceOpt = 'o'
  	self~ErrorDest = pctP || self~Name'.error.log'
  	self~OutputDest = pctP || self~Name'.log'

	if Options~wordpos("NOTRACE") = 0 then do
   
   	p = .AOMrsRegistry~new
   	if p~InitCode = 0 then do
   		RTO. = p~GetRunTimeOptions(self~Exec)
   		pct = p~GetSettings('LogDirectory')
   		pctD = filespec('Drive', pct)
   		pctP = filespec('Path', pct'\')
   		p~close
   		self~TraceOpt = RTO.TraceOpt
   		self~ErrorDest = RTO.ErrorDest
   		self~OutputDest = RTO.OutputDest
   		end
   
   	pctT = time('Long')~translate(' ',':.')~space(0)
   	self~ErrorDest = BuildFileName(self~ErrorDest, pctD, pctP, pctN, pctQ, pctT, '.error.log')
   	self~OutputDest = BuildFileName(self~OutputDest, pctD, pctP, pctN, pctQ, pctT, '.log')
   
   	.local['ERROR']~destination(.AOMrsLogQueue~new('ERROR', self, pctQ))
   	.local['OUTPUT']~destination(.AOMrsLogQueue~new('OUTPUT', self, pctQ))
		end


::CLASS AOMrsRegistry SUBCLASS WindowsRegistry PUBLIC

::METHOD Key ATTRIBUTE
::METHOD RegKey ATTRIBUTE
::METHOD PagSrv ATTRIBUTE
::METHOD SrvCnts ATTRIBUTE
::METHOD defaultname ATTRIBUTE

::METHOD init

	expose GLB.
	self~defaultname = 'The AOMrsRegistry class'
	GLB.TraceOpt = 'O'

	self~Key = "SOFTWARE\AOM Remote Services"
	self~RegKey = self~Key
	self~PagSrv = self~Key"\Paging Services"
	self~SrvCnts = "Service Centers"
	
	self~init:super

--	if self~InitCode = 0 then do
--		parse value self~GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--		if RC = 0 then do
--			GLB.TraceOpt = TraceOption
--			RC = trace(GLB.TraceOpt)
--			end
--		end


::METHOD GetPagingServicesDefault

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg VarName

	VarValue.Data = .NIL
		
	if self~open(self~Local_Machine, self~PagSrv'\Settings') \= 0 then do
		select
			when VarName = 'QueueName' then do
				VarValue. = self~getvalue(, VarName)
				if VarValue. \= "RETSTEM." then VarValue.Data = GetSettings('RexxQueuePrefix')'SNPP'
				end
			when VarName = 'QueueWaitTime' then do
				VarValue. = self~getvalue(, VarName)
				if VarValue. \= "RETSTEM." then VarValue.Data = 10
				end
			otherwise
			VarValue. = self~getvalue(, VarName)
			if VarValue. \= "RETSTEM." then VarValue.Data = self~GetSettings(VarName)
			end
		end
	self~close()
	return VarValue.Data
		
							 
							 
::METHOD GetPagingServiceCenters

	expose GLB.
--	RC = trace(GLB.TraceOpt)

--	use arg SC.
	
	if self~open(self~Local_Machine, self~PagSrv'\'self~SrvCnts) \= 0 then Do
		hSrvCnts = self~Current_Key

		self~list(hSrvCnts, Key.)
		iSC = 0
		do iKey over Key.
			if self~open(hSrvCnts, Key.iKey) \= 0 then do
				Status. = self~getvalue(, 'Status')
				if Status.data = '1' then do

					Protocol.    = self~getvalue(, 'Protocol')
					Number.      = self~getvalue(, 'Number')
					COMport.     = self~getvalue(, 'COMport')
					COMinit.     = self~getvalue(, 'COMinit')
					COMmode.     = self~getvalue(, 'COMmode')
					Description. = self~getvalue(, 'Description')
					QueueName.   = self~getvalue(, 'QueueName')
					AreaCode.    = self~getvalue(, 'AreaCode')
					Limit.       = self~getvalue(, 'Limit')
	
					if Protocol.    \= "RETSTEM." then Protocol.Data = 'TAP'
					if Number.      \= "RETSTEM." then call MSG004 Key.iKey
					if COMport.     \= "RETSTEM." then COMport.Data = self~GetPagingServicesDefault('COMport')
					if COMinit.     \= "RETSTEM." then COMinit.Data = self~GetPagingServicesDefault('COMinit')
					if COMmode.     \= "RETSTEM." then COMmode.Data = self~GetPagingServicesDefault('COMmode')
					if Description. \= "RETSTEM." then Description.Data = 'unknown'
					if QueueName.   \= "RETSTEM." then QueueName.Data = self~GetPagingServicesDefault('QueueName')'_'translate(Key.iKey)
					if AreaCode.    \= "RETSTEM." then AreaCode.Data = ''
					if Limit.       \= "RETSTEM." then Limit.Data = 0

--					supProtocol. = self~getvalue(hSettings, Protocol.Data)
--					if supProtocol.Data \= '1' then do
--						call MSG003 Protocol.Data Key.iKey
--						end
--					else do
						iSC = iSC + 1
						SC.iSC.hKey        = self~Current_Key
						SC.iSC.Name        = Key.iKey
						SC.iSC.Protocol    = Protocol.Data
						SC.iSC.Number      = Number.Data
						SC.iSC.COMport     = COMport.Data
						SC.iSC.COMinit     = COMinit.Data
						SC.iSC.COMmode     = COMmode.Data
						SC.iSC.Description = Description.Data
						SC.iSC.QueueName   = QueueName.Data
						SC.iSC.AreaCode    = AreaCode.Data
						SC.iSC.Limit       = Limit.Data
						call MSG005 Key.iKey
--						end
					end
		
				else do
					call MSG006 Key.iKey
					DROP SC.iKey
					end
				end
			self~close()
			end
		SC.0 = iSC
		end
	self~close(SrvCnts)
	return SC.

MSG002:	say 'Registry Key' arg(1) 'failed to open'
			exit

MSG003:	say 'Protocol' arg(1) 'for Service Center' arg(2) 'is not supported'
			return
	
MSG004:	say 'Missing or invalid Phone Number for Service Center' arg(1)
			exit

MSG005:	say 'Service Center' arg(1) 'is now enabled'
			return

MSG006:	say 'Service Center' arg(1) 'is now disabled'
			return

	
::METHOD GetHMCConfig

	expose GLB.
--	RC = trace(GLB.TraceOpt)

  	use arg argHMC
	
	HMC.Name = ''
	HMC.ApiTimeOut = ''
	HMC.CommunityName = ''
	HMC.HostName = ''
	
	if self~open(self~Local_Machine, self~Key'\HMC') \= 0 then do
		hHMC = self~Current_Key
	   if arg(1,'Omitted') | argHMC = '' then do
			DefaultHMC. = self~getvalue()
			if DefaultHMC. \= "RETSTEM." then raise syntax 93.903 array ( 'HMC Name' )
			                             else HMC.Name = DefaultHMC.Data
	   	end
	   else HMC.Name = argHMC
	   
		if self~open(hHMC, HMC.Name) \= 0 then do
			ApiTimeOut.    = self~getvalue(, 'ApiTimeOut')
			CommunityName. = self~getvalue(, 'CommunityName')
			HostName.      = self~getvalue(, 'HostName')
	
			if ApiTimeOut.    \= "RETSTEM." then ApiTimeOut.Data = 70000
			if CommunityName. \= "RETSTEM." then CommunityName.Data = ''
			if HostName.      \= "RETSTEM." then HostName.Data = ''

			HMC.ApiTimeOut    = ApiTimeOut.Data
			HMC.CommunityName = CommunityName.Data
			HMC.HostName      = HostName.Data
			end
		else HMC.Name = ''
		end

	return HMC.


::METHOD GetTaskList

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	if self~open(self~Local_Machine, self~Key'\Settings\Tasklist') \= 0 then do
		hTasklist = self~Current_Key

		self~list(hTasklist, Key.)
		iTask = 0
		do iKey over Key.
			if self~open(hTasklist, Key.iKey) \= 0 then do
				hTask = self~Current_Key
				DesiredState.   = self~getvalue(, 'DesiredState')
				Options.        = self~getvalue(, 'Options')
				StartCommand.   = self~getvalue(, 'StartCommand')
				StartDirectory. = self~getvalue(, 'StartDirectory')

				if DesiredState.   \= "RETSTEM." then DesiredState.Data = 'Running'
				if Options.        \= "RETSTEM." then Options.Data = ''
				if StartCommand.   \= "RETSTEM." then do
					StartCommand.Data = ''
					DesiredState.Data = 'Stopped'
					end
				if StartDirectory. \= "RETSTEM." then StartDirectory.Data = self~GetSettings('StartDirectory')

				iTask = iTask + 1
				if Key.iKey~word(1)~verify('0123456789') = 0 then w = 2
				                                             else w = 1
				Task.iKey.TaskName       = Key.iKey~subword(w)
				Task.iKey.DesiredState   = DesiredState.Data
				Task.iKey.Options        = Options.Data
				Task.iKey.StartCommand   = StartCommand.Data
				Task.iKey.StartDirectory = StartDirectory.Data
		  		self~close(hTask)
				end
			end
		Task.0 = iTask
		self~close(hTasklist)
		end

	return Task.


::METHOD SetMIBs

	expose GLB.
--	RC = trace(GLB.TraceOpt)

  	use arg argHMC, MIB.

	HMC.Name = ''
	
	if self~open(self~Local_Machine, self~Key'\HMC') \= 0 then do
		hHMC = self~Current_Key
	   if arg(1,'Omitted') | argHMC = '' then do
			DefaultHMC. = self~getvalue()
			if DefaultHMC. \= "RETSTEM." then raise syntax 93.903 array ( 'HMC Name' )
			                             else HMC.Name = DefaultHMC.Data
	   	end
	   else HMC.Name = argHMC
	   
		if self~open(hHMC, HMC.Name) \= 0 then do
			self~delete(,'MIB')
			hMIB = self~create(,'MIB')
   		if hMIB \= 0 then do
   			do MIBid over MIB.
					if substr(MIBid, lastpos('.',MIBid)+1) = 'TYPE' then iterate
					if substr(MIBid, lastpos('.',MIBid)+1) = 'DATA' then iterate
					if substr(MIBid, lastpos('.',MIBid)+1) = 'DESC' then iterate
					hMIBid = self~create(hMIB,MIBid)
         		if hMIBid \= 0 then do
        				self~setvalue(hMIBid, 'Type', MIB.MIBid.TYPE)
        				self~setvalue(hMIBid, 'Data', MIB.MIBid)
        				self~setvalue(hMIBid, 'Description', MIB.MIBid.DESC)
        				self~setvalue(hMIBid, 'ConvertedData', MIB.MIBid.DATA)
         			end
   				end
   			end
   		self~close()
			end
  		self~close(hHMC)
		end

	return


::METHOD GetSettings

	expose GLB.
--	RC = trace(GLB.TraceOpt)

  	use arg argValue

	if self~open(self~Local_Machine, self~Key'\Settings') \= 0 then do
		value. = self~getvalue(, argValue)
		if value. \= "RETSTEM." then raise syntax 93.913 array ( 'Settings Value', argValue )
		self~close
		return value.Data
		end


::METHOD GetRunTimeOptions

	expose GLB.
--	RC = trace(GLB.TraceOpt)

  	use arg argExec, argValue
	
	if arg() = 1 then do
		Src.TraceOpt = 'o'
		Src.ErrorDest = argExec'.error.log'
		Src.OutputDest = argExec'.log'
	
		if self~open(self~Local_Machine, self~Key'\Settings\RUNOPTS') \= 0 then do
			hRTO = self~Current_Key
			Default. = self~getvalue()
			if Default. = "RETSTEM." then do
				if self~open(hRTO, Default.Data) \= 0 then do
					DefaultTraceOpt.   = self~getvalue(, 'TraceOption')
					DefaultErrorDest.  = self~getvalue(, 'ErrorDestination')
					DefaultOutputDest. = self~getvalue(, 'OutputDestination')
					self~close
					if DefaultTraceOpt.   = "RETSTEM." then Src.TraceOpt   = DefaultTraceOpt.Data
					if DefaultErrorDest.  = "RETSTEM." then Src.ErrorDest  = DefaultErrorDest.Data
					if DefaultOutputDest. = "RETSTEM." then Src.OutputDest = DefaultOutputDest.Data
					end
				end

			if self~open(hRTO, argExec) \= 0 then do
				TraceOpt.   = self~getvalue(, 'TraceOption')
				ErrorDest.  = self~getvalue(, 'ErrorDestination')
				OutputDest. = self~getvalue(, 'OutputDestination')
				self~close
				if TraceOpt.   = "RETSTEM." then Src.TraceOpt   = TraceOpt.Data
				if ErrorDest.  = "RETSTEM." then Src.ErrorDest  = ErrorDest.Data
				if OutputDest. = "RETSTEM." then Src.OutputDest = OutputDest.Data
				end

			self~close(hRTO)
			end

		return Src.
		end
	
	else do
		retRC = 8
		value = ''

		if self~open(self~Local_Machine, self~Key'\Settings\RUNOPTS') \= 0 then do
			hRTO = self~Current_Key
			Default. = self~getvalue()
			if Default. = "RETSTEM." then do
				if self~open(hRTO, Default.Data) \= 0 then do
					DefaultValue. = self~getvalue(, argValue)
					self~close
					if DefaultValue. = "RETSTEM." then do
						retValue = DefaultValue.Data
						retRC = 0
						end
					end
				end

			if self~open(hRTO, argExec) \= 0 then do
				retValue. = self~getvalue(, argValue)
				self~close
				if retValue.   = "RETSTEM." then do
					retValue   = retValue.Data
					retRC = 0
					end
				end

			self~close(hRTO)
			end

		return retRC retValue
		end
	


::CLASS AOMrsLog PUBLIC SUBCLASS stream

::METHOD init

	expose oldStream LogHeader GLB.
	GLB.TraceOpt = 'O'
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
--		RC = trace(GLB.TraceOpt)
--		end

	use arg StreamName, Src, LogFile

	parse var Src Src.Env Src.Mode Src.Path
	Src.Exec = filespec('name', Src.Path)
	Src.Name = left(Src.Exec, min(lastpos('.',Src.Exec)-1, length(Src.Exec)))

	if arg(3, 'Omitted') then LogFile = ''

	oldStream = .local[StreamName]~current

  	self~init:super(LogFile)
	self~command('OPEN WRITE APPEND SHARED NOBUFFER')

	LogHeader = left('['SysQueryProcess('PID')'/'SysQueryProcess('TID')']',15) left(Src.Exec,12)  '  '
	line = AODATE() AOJDATE() AOTIME() LogHeader 'Starting' filespec('name', Src.Path)
	return
	
::METHOD close

	expose oldStream LogHeader GLB.
--	RC = trace(GLB.TraceOpt)

	self~close:super
	oldStream~close
	line = AODATE() AOJDATE() AOTIME() LogHeader 'Stopping' filespec('name', Src.Path)
	return oldStream	
	
::METHOD lineout

	expose oldStream LogHeader GLB.
--	RC = trace(GLB.TraceOpt)

	use arg line
	oldStream~lineout(line)
	return self~lineout:super(AODATE() AOJDATE() AOTIME() LogHeader line)

::METHOD charout

	expose oldStream LogHeader GLB.
--	RC = trace(GLB.TraceOpt)

	use arg char
	oldStream~charout(char)
	return self~charout:super(AODATE() AOJDATE() AOTIME() LogHeader char)


::CLASS AOMrsLogQueue PUBLIC SUBCLASS stream

::METHOD init

	expose oldStream GLB.
	GLB.TraceOpt = 'O'
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
--		RC = trace(GLB.TraceOpt)
--		end

	use arg StreamName, GLB.TRXid, Extension

	oldStream = .local[StreamName]~current
	GLB.AOQEXEC = GLB.TRXID~Exec StreamName Extension

	GLB.Header = left('['SysQueryProcess('PID')'/'SysQueryProcess('TID')']',15) left(GLB.TRXid~Exec,12)  '  '
	GLB.RexxQueuePrefix = GetSettings('RexxQueuePrefix')

	assignedQueueName = CreateQueue(GLB.RexxQueuePrefix'LOG', 'NOECHO')

	
::METHOD lineout

	expose oldStream GLB.
--	RC = trace(GLB.TraceOpt)

	use arg line
	oldStream~lineout(line)

   dlm = '00'x
   AOQRC = 0
   AOQQNAME = ''
   AOQEXEC = GLB.AOQEXEC
   AOQCMD = ''
	qHeader = dlm||AOQRC||dlm||AOQQNAME||dlm||AOQEXEC||dlm||AOQCMD||dlm||date() time()||dlm
	qData = 1 || dlm || AODATE() AOJDATE() AOTIME() GLB.Header line || dlm
	
	PrevQueueName = RxQueue('Set', GLB.RexxQueuePrefix'LOG')
   queue qHeader || qData
	PrevQueueName = RxQueue('Set', PrevQueueName)

	return 0

::METHOD charout

	expose oldStream LogHeader GLB.
--	RC = trace(GLB.TraceOpt)

	use arg char
	oldStream~charout(char)
	return 0



::CLASS AOMrsQueue PUBLIC

::METHOD Name ATTRIBUTE
::METHOD defaultname ATTRIBUTE


::METHOD init

	expose GLB.
	self~defaultname = 'The AOMrsQueue class'
	
--	GLB.TraceOpt = 'O'
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
--		RC = trace(GLB.TraceOpt)
--		end

	use arg GLB.TRXid, QueueName

   if arg() < 1 then raise syntax 93.901 array ( '1-2' )
   if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'TRXid' )

   if arg(2,'Omitted') then do
	   AssignedQueueName = RxQueue('Create')
	   GLB.AutoDelete = .TRUE
	   end
   else do
	   GLB.AutoDelete = .FALSE
   	AssignedQueueName = RxQueue('Create', QueueName)
   	if AssignedQueueName >< QueueName then do
   		rc = RxQueue('Delete', AssignedQueueName)
   		AssignedQueueName = QueueName
   		end
   	end
	self~Name = AssignedQueueName


::METHOD queued

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	PrevQueueName = RxQueue('Set', self~Name)
	return queued()


::METHOD String2Stem PRIVATE UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg string.

	do i over string.
		return string.
		end

	stem.1 = string.
	return stem.
	

::METHOD BuildQElement PRIVATE UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg AOQRC, AOQQNAME, Data., AOQCMD

   dlm = '00'x
	qHeader = dlm||AOQRC||dlm||AOQQNAME||dlm||GLB.TRXid~Exec||dlm||AOQCMD||dlm||date() time()||dlm
	qData = dlm
	qData.0 = 0
	Data. = self~String2Stem(Data.)
--	do i over Data.
--		if i = 0 then iterate
--		qData = qData || Data.i || dlm
--		qData.0 = qData.0 + 1
--		end
	si = SortIndex(Data.)
	do while si~AVAILABLE
		if si~ITEM \= 0 then do
			qData = qData || Data.[si~ITEM] || dlm
			qData.0 = qData.0 + 1
			end
		si~NEXT
		end

	return qHeader || qData.0 || qData


::METHOD QueueAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg QueueName, AOQRC, AOQQNAME, Data., AOQCMD

   if arg(1, 'Omitted') then QueueName = self~Name
   if arg(2, 'Omitted') then AOQRC = 0
   if arg(3, 'Omitted') then AOQQNAME = ''
   if arg(5, 'Omitted') then AOQCMD = ''

	PrevQueueName = RxQueue('Set', QueueName)

   qElement = self~BuildQElement(AOQRC, AOQQNAME, Data., AOQCMD)
	signal on syntax name BadQueue
   queue qElement
	signal off syntax
	return

BadQueue:
	say '+++ Failure in system service: SYSTEM QUEUE, Queue' QueueName 'raised' condition('C') 'Condition'
	return


::METHOD RequeueAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg QueueName, qElement

   if arg(1, 'Omitted') then QueueName = self~Name

	PrevQueueName = RxQueue('Set', QueueName)

	signal on syntax name BadQueue
   queue qElement
	signal off syntax
	return

BadQueue:
	say '+++ Failure in system service: SYSTEM QUEUE, Queue' QueueName 'raised' condition('C') 'Condition'
	return


::METHOD PushAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg QueueName, AOQRC, AOQQNAME, Data., AOQCMD

   if arg(2, 'Omitted') then AOQRC = 0
   if arg(3, 'Omitted') then AOQQNAME = ''
   if arg(5, 'Omitted') then AOQCMD = ''

	PrevQueueName = RxQueue('Set', QueueName)
   push self~BuildQElement(AOQRC, AOQQNAME, Data., AOQCMD)


::METHOD WaitAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg Delay, Data.

   if arg() > 2 then raise syntax 93.902 array ( '0-2' )
   if arg(1,'Omitted') then Delay = -1

	PrevQueueName = RxQueue('Set', self~Name)

	if Delay > 0 then do
		TimeOutMessage = .message~new(self, 'QueueAOMrsQueue', 'I', self~Name, 100,, Data.)
		Timer = .alarm~new(Delay, TimeOutMessage)
		end
	
	do forever
   	if Delay = 0 & queued() = 0 then do
   		qElement = self~BuildQElement(4,, Data.)
   		leave
   		end
		qElement = linein('QUEUE:')
		if qElement = "The NIL object" then iterate
		leave
		end

	if Delay > 0 then do
		Timer~cancel
		end

	return qElement
	

::METHOD PullAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg Delay, Data.

   if arg() > 2 then raise syntax 93.902 array ( '0-2' )
   if arg(1,'Omitted') then Delay = -1

	q.AOQDATA = self~WaitAOMrsQueue(Delay, Data.)

	parse var q.AOQDATA dlm 2 q.AOQRC     (dlm),
	                          q.AOQQNAME  (dlm),
                             q.AOQEXEC   (dlm),
                             q.AOQCMD    (dlm),
                             q.AOQTOD    (dlm),
                             q.AOQLINE.0 (dlm),
                             qData
                              
	if q.AOQLINE.0~datatype('NUM') then do
		do i = 1 to q.AOQLINE.0
			parse var qData q.AOQLINE.i (dlm) qData
			end
		end
	else do
		q.AOQLINE.0 = 2
		q.AOQLINE.1 = 'Invalid queue element'
		q.AOQLINE.2 = q.AOQDATA
		end

	return q.


::METHOD ClearAOMrsQueue UNGUARDED

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	PrevQueueName = RxQueue('Set', self~Name)

	QElements = queued()
	do QElements
		line = linein("QUEUE:")
		end
	return QElements


::METHOD DeleteAOMrsQueue

	expose GLB.
--	RC = trace(GLB.TraceOpt)
	
	GLB.AutoDelete = .TRUE
	self~uninit


::METHOD uninit

	expose GLB.
--	RC = trace(GLB.TraceOpt)
	
	if GLB.AutoDelete then call RxQueue 'Delete', self~Name



::CLASS shrvpool SUBCLASS AOMrsRegistry PUBLIC

::METHOD Key ATTRIBUTE
::METHOD PoolId ATTRIBUTE

::METHOD init

	expose GLB.
	GLB.TraceOpt = 'O'
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
--		RC = trace(GLB.TraceOpt)
--		end

	use arg PoolId
	
	self~init:super
	self~Key = self~RegKey || "\Shared Variable Pool"
	self~PoolId = PoolId

::METHOD open

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg hKey, SubKey

	if arg(1,'Omitted') then do
		return self~open:super(self~Local_Machine, self~Key || arg(2))
		end
	else do
		return self~open:super(hKey, arg(2))
		end

::METHOD close

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg hKey

	if arg(1,'Omitted') then do
		return self~close:super
		end
	else do
		return self~close:super(hKey)
		end

::METHOD LocatePool PRIVATE

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	hKey = self~open(self~Local_Machine, self~Key)
	if hKey \= 0 then do
		PoolId. = self~getvalue(,self~PoolId)
		if PoolId. \= "RETSTEM." then do
			PoolId. = self~getvalue()
			if PoolId. \= "RETSTEM." then PoolId.Data = "LOCAL"
			end
  		if self~open(, PoolId.Data) = 0 then self~create(, PoolId.Data)
  		self~close(hKey)
  		hKey = self~current_key
  		end
	return hKey	

::METHOD VerifyPoolId

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg PoolId
	
	hKey = self~open(self~Local_Machine, self~Key)
	if hKey \= 0 then do
		if arg(1,'Exists') then PoolId. = self~getvalue(,PoolId)
								 else PoolId. = self~getvalue(,self~PoolId)
		if PoolId. \= "RETSTEM." then do
			PoolId. = self~getvalue()
			if PoolId. \= "RETSTEM." then PoolId.Data = "LOCAL"
			end
  		end
	self~close(hKey)
	return PoolId.Data

::METHOD shrvput

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg VarName, VarValue

	if self~LocatePool = 0 then return 0
	self~setvalue(, VarName, VarValue, "NORMAL")
	return 1
	

::METHOD shrvget

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg VarName

	if self~LocatePool = 0 then return 0

	Value. = self~getvalue(, VarName)
	if Value. \= "RETSTEM." then return 0
	return 1 Value.Data


::METHOD shrvdel

	expose GLB.
--	RC = trace(GLB.TraceOpt)

	use arg VarName

	if self~LocatePool = 0 then return 0

	Value. = self~deletevalue(, VarName)
	return 1
