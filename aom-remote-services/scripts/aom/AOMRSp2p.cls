
::REQUIRES "servers.cls"               /* Load the servers framework        */   
::REQUIRES "security.cls"              /* Load the security framework       */   
::REQUIRES "clients.cls"
::REQUIRES "AOMRS.CLS"


::ROUTINE GetP2PData PUBLIC

	use arg Packet
	
	parse var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
	parse var Data dlm 2 Data.0 (dlm) Data 
	do i = 1 to Data.0
		parse var Data Data.i (dlm) Data
		end

	return Data.


::ROUTINE Cmdlist

	hiddenCmds = .set~of("UNKNOWN", "INIT") 

	commandSupplier = .CommandProcessor~methods(.nil)
	cmds = commandSupplier~index         /* get first command from supplier   */ 
	commandSupplier~next                 /* move to the next supplier entry   */ 

	do while commandSupplier~available
		cmd = commandSupplier~index
		if \hiddenCmds~hasindex(cmd) then cmds = cmds"," cmd
		commandSupplier~next
		end
		
	return cmds


/*--------------------------------------------------------------------------*/
/* Client Class definition                                                  */
/*--------------------------------------------------------------------------*/
::CLASS AOMP2PClient SUBCLASS tcpClient PUBLIC

::METHOD DefaultName ATTRIBUTE
::METHOD LinkId      ATTRIBUTE
::METHOD RemoteData  ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD init
	expose GLB.

	self~defaultname = 'The P2PClient class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

   use arg server, port, client, RemoteData
                                      /* Let the superclass do the init    */
   self~init:super(server, port, client)

	self~SetOption("SO_RCVTIMEO", 5000)

	if self~connected then do
		self~RemoteData = RemoteData
		self~LinkId = client
		self~XID
		end


/*--------------------------------------------------------------------------*/
::METHOD reconnect
	expose GLB.
	RC = trace(GLB.TraceOpt)

   self~reconnect:super
	if self~connected then self~XID


/*--------------------------------------------------------------------------*/
::METHOD XID
	expose GLB.
	RC = trace(GLB.TraceOpt)

   Data = 'NAME=AOMrsP2P.CLS;VERSION=3.1.36;MAINTENANCE=2002/06/10 (c) Copyright Kulovits Christian 2002;REPLY=YES;DATA='self~RemoteData';CLIENTID='self~LinkId';'
   RC = self~comsdrcv(Data, 'ID', 4096)

	if RC > 0 then do
		q.AOQRC = RC
		Packet = self~output
		parse var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
      RC = SignalAOMrsEvent('AOMRS-P2PC-ID',,
                            '',,
                            self~server,,
                            self~port,,
                            0,,
                            'AOMRS-P2PC-ID' self~server self~port self~client self~option strip(Data))
		end
	else do
		q.AOQRC = 12
      RC = SignalAOMrsEvent('AOMRS-P2PC-ID',,
                            '',,
                            self~server,,
                            self~port,,
                            0,,
                            'AOMRS-P2PC-ID' self~server self~port self~client self~option 'failed')
		end

/*--------------------------------------------------------------------------*/
::METHOD comsdrcv
	expose GLB.
	RC = trace(GLB.TraceOpt)

   use arg Data, dType, lReply

	lReply = lReply~d2c(2)
   lSend  = length(Data)~d2c(2)

	if self~RemoteData = 'ASCII' then do
		lReply = lReply~reverse
	   lSend  = lSend~reverse
		LinkId = self~LinkId
	   end
	else do
		dType = a2e(left(dType,8))
		Data = a2e(Data)
		LinkId = a2e(left(self~LinkId,8))
		end
   Buffer = ''
   Buffer = overlay(LinkId, Buffer, 1, 8)
   Buffer = overlay(dType,  Buffer, 9, 8)
   Buffer = overlay(lReply, Buffer, 17, 2)
   Buffer = overlay(lSend,  Buffer, 19, 2)
   Buffer = overlay(Data,   Buffer, 21)
    
   RC = self~send(Buffer)
   if RC > 0 then RC = self~comrcv

   if RC = -1 then do
   	-- reconnect and retry immediate
		self~reconnect
	   if self~connected then do
	   	RC = self~send(Buffer)
		   if RC > 0 then RC = self~comrcv
			end
   	end

   if RC = -1 then self~connected = 0
   return RC


::METHOD comrcv
	expose GLB.
	RC = trace(GLB.TraceOpt)

   use arg Data, dType, lReply

  	RC = self~receive
  	if RC > 0 then do
   	Packet = self~output
		parse var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
		if self~RemoteData = 'ASCII' then lSend = lSend~reverse
		lSend = lSend~c2d		
		if Packet~length < lSend + 20 then do
   		do while Packet~length < lSend + 20
   			RC = self~receive
   			if RC > 0 then do
   				Packet = Packet || self~output
   				end
   			else leave
   			end
   		self~concat(Packet)
   		end
		end
    
   if RC = -1 then self~connected = 0
   return RC



/*--------------------------------------------------------------------------*/
::METHOD shutdown UNGUARDED            /* shutdown the client               */
	expose GLB.
	RC = trace(GLB.TraceOpt)

	self~shutdown:super                  /* shutdown the tcpClient            */
	rc = Beep(800, 500)                  /* with a long beep                  */
	rc = Beep(600, 200)                  /* and a short one                   */


::CLASS AOMp2pServer SUBCLASS tcpServer PUBLIC

::METHOD DefaultName ATTRIBUTE

::METHOD init

	expose GLB. Sessions sSocket port Src.

	self~defaultname = 'The P2PServer class'

	GLB.TraceOpt = 'O'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Port 
 
	parse source Src.Env Src.Mode Src.Path
	Src.Exec = filespec('name', Src.Path)

	self~init:super(Port)
	Sessions = .bag~new


::METHOD NewClientOnlyASCII UNGUARDED

-- negotiates data type to ASCII only
-- since AF/Operator 340 does not supply translation table overwrite from ASCII to EBCDIC
-- use Datatype EBCDIC and Perform translation on remote workstation. KUL 10.10.2005
 
	expose GLB. Sessions Src.
	RC = trace(GLB.TraceOpt)

	use arg cSocket

	prefix = cSocket~ReceiveData
	Parse var prefix 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data

	if DataType = a2e(left('ID',8)) then do
		-- ID record in EBCDIC received
   	data = ''
   	SendData = 'NAME='Src.Path';DATA=ASCII;CLIENTID='cSocket~HostName';REPLY=YES'
   	lSend = SendData~length~d2c(2)~reverse
		lReply = 512~d2c(2)~reverse
   	data = data~overlay(LinkId,1,8)
   	data = data~overlay('ID',9,8)
   	data = data~overlay(lReply,17,2)
   	data = data~overlay(lSend,19,2)
   	data = data~overlay(SendData,21)

		cSocket~SendData(data)

		prefix = cSocket~ReceiveData
		Parse var prefix 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
		end

	ID. = ''
	do until data = ''
		parse var data kv ';' data
		parse var kv k '=' v
		ID.k = v 
		end

	ID.CLIENTID = ID.CLIENTID~left(8)
	
	if ID.REPLY = 'YES' then do
   	data = ''
   	SendData = 'NAME='Src.Path';DATA=ASCII;CLIENTID='cSocket~HostName';REPLY=NO'
   	lSend = SendData~length~d2c(2)~reverse
		lReply = 0~d2c(2)~reverse
   	data = data~overlay(LinkId,1,8)
   	data = data~overlay('ID',9,8)
   	data = data~overlay(lReply,17,2)
   	data = data~overlay(lSend,19,2)
   	data = data~overlay(SendData,21)
   	cSocket~SendData(data)
		end

	say "  * P2P  ("ID.CLIENTID")  New client, IP address" cSocket~dotAddress" ("cSocket~HostName") on" cSocket

                                        /* Create a session at server        */ 
	session = .Session~new(self, cSocket, ID.CLIENTID)
	session~logon(Sessions)              /* and start it                      */
	Sessions~put(session)                /* Put new client socket in Sessions */
                                        /* NewClient must return NOTHING!    */                                   
	return                               /* otherwise it blocks accepting     */
                                        /* new clients!                      */


::METHOD NewClient UNGUARDED

	expose GLB. Sessions Src.
	RC = trace(GLB.TraceOpt)

	use arg cSocket

	prefix = cSocket~ReceiveData
	Parse var prefix 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data

	if DataType = a2e(left('ID',8)) then do
		-- ID record in EBCDIC received
		cSocket~RemoteData = "EBCDIC"
		Data = e2a(Data)
		end
	else do
		cSocket~RemoteData = "ASCII"
		end

	ID. = ''
	do until data = ''
		parse var data kv ';' data
		parse var kv k '=' v
		ID.k = v 
		end

	ID.CLIENTID = ID.CLIENTID~left(8)
	
	if ID.REPLY = 'YES' then do
   	data = ''
   	SendData = 'NAME='Src.Path';DATA='cSocket~RemoteData';CLIENTID='cSocket~HostName';REPLY=NO'
   	lSend = SendData~length~d2c(2)
		lReply = 0~d2c(2)
		if cSocket~RemoteData = 'ASCII' then do
			lSend = lSend~reverse
			lReply = lReply~reverse
			ID = 'ID'
			end
		else do
			ID = a2e(left('ID',8))
			SendData = a2e(SendData)
			end
   	data = data~overlay(LinkId,1,8)
   	data = data~overlay(ID,9,8)
   	data = data~overlay(lReply,17,2)
   	data = data~overlay(lSend,19,2)
   	data = data~overlay(SendData,21)
   	cSocket~SendData(data)
		end

	say "  * P2P  ("ID.CLIENTID")  New client, IP address" cSocket~dotAddress" ("cSocket~HostName") on" cSocket

                                        /* Create a session at server        */ 
	session = .Session~new(self, cSocket, ID.CLIENTID)
	session~logon(Sessions)              /* and start it                      */
	Sessions~put(session)                /* Put new client socket in Sessions */
                                        /* NewClient must return NOTHING!    */                                   
	return                               /* otherwise it blocks accepting     */
                                        /* new clients!                      */


::METHOD terminate

	expose GLB. Sessions
	RC = trace(GLB.TraceOpt)

	do session over Sessions
		session~logoff(Sessions)          /* Logoff all sessions               */      
		end



::CLASS Session
::METHOD name ATTRIBUTE
::METHOD dotAddress ATTRIBUTE
::METHOD HostName ATTRIBUTE


::METHOD init

	expose server cSocket NL
	use arg server, cSocket, ClientId      /* Parameters                        */  


	NL = x2c('0d0a')
	self~name = ClientId
	self~dotAddress = cSocket~dotAddress
	self~HostName = cSocket~HostName

::METHOD logon 

	expose server cSocket NL
	use arg Sessions           


	processor = .CommandProcessor~new(cSocket, self~name, NL)
	running = .TRUE                      /* set session active                */
	reply

	do while running
		CommandLine = cSocket~ReceiveData
		if \cSocket~stillOpen then do
			-- if connection was reset, end client session
			self~logoff(Sessions)			
			leave
			end

		Parse Var CommandLine 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data

		if cSocket~RemoteData = 'ASCII' then do
   		DataType = DataType~translate~strip
   		lSend = lSend~reverse~c2d
   		lReply = lReply~reverse~c2d
   		end
   	else do
   		DataType = e2a(DataType)~translate~strip
   		lSend = lSend~c2d
   		lReply = lReply~c2d
   		Data = e2a(Data)
   		end

  		say "  * PSP  ("self~name")  "datatype Data

		Select
			When Datatype = 'ID' then Processor~ID(Data)
			When Datatype = 'EXEC' then Processor~EXEC(Data, LinkId, lReply)
			When Datatype = 'USRDATA' then Processor~USRDATA(Data, LinkId, lReply)
			Otherwise
			End

--		if Message~result = "#>>End_of_session<<#" then do
--			self~logoff(Sessions)
--			leave
--			end
--
--		if Message~result = "#>>Shutdown<<#" then do
--			say "Shutting down" Sessions~makearray~last "sessions!" 
--			running = .FALSE                 /* switch off session running        */
--			end
		end


::METHOD logoff UNGUARDED

	expose cSocket NL 
	use arg Sessions           

	say "  * P2P  ("self~name")  Shutdown "self~dotAddress" ("self~HostName") on "cSocket

	Sessions~remove(self)
--	cSocket~SendData("#>>End_of_session<<#"NL)
	cSocket~Close



::CLASS CommandProcessor
::METHOD name ATTRIBUTE


::METHOD init

	expose GLB. cSocket NL 
	GLB.TraceOpt = 'o'
	RC = trace(GLB.TraceOpt)

	use arg cSocket, Name, NL
	self~name = Name 


::METHOD ID
	
	expose GLB. cSocket NL
	RC = trace(GLB.TraceOpt)

	use arg option

	say "  * P2P  ("self~name")  ID received from IP address" cSocket~dotAddress "("cSocket~HostName") on" cSocket

   RC = SignalAOMrsEvent('AOMRS-P2P-ID',,
                         '',,
                         cSocket~HostName,,
                         cSocket~dotAddress,,
                         0,,
                         'AOMRS-P2P-ID' cSocket~HostName cSocket~dotAddress strip(option))
	return ""                            /* the session can continue          */


::METHOD EXEC

	expose GLB. cSocket NL
	RC = trace(GLB.TraceOpt)

	use arg option, LinkId, lReply

 	Parse Var Option Program_Name Remaining_Data
 	Program_Name = strip(Program_Name)
	say "  * P2P  ("self~client")  EXEC received from IP address" cSocket~dotAddress "("cSocket~HostName") on" cSocket
 	Say '  * P2P  ("self~client")  Starting:' Program_Name			
 	Say '  * P2P  ("self~client")      Parm:' Remaining_Data
 	
--   rc = RxWinExec(Program_Name Remaining_Data)
--	'START /B 'Program_Name Remaining_Data "| rxqueue"

	if SearchFile(Program_Name) \= '' then do
	
   	'START /B 'Program_Name Remaining_Data '| rxqueue'
   
   	SendData = ''
   	do while queued() > 0
   		parse pull line
   		SendData = SendData line
   		end 
   	end
   else do
   	SendData = "8 '"Program_Name"' is not recognized as an external command, operable program or batch file."
   	end
	
	if lReply > 0 then do
		lSend = SendData~length~d2c(2)
		lReply = 0~d2c(2)
		data = ''
		if cSocket~RemoteData = 'ASCII' then do
			lSend = lSend~reverse
			lReply = lReply~reverse
			DATARPLY = 'DATARPLY'
			SendData
			end
		else do
			DATARPLY = a2e('DATARPLY')
			SendData = a2e(SendData)
			end
		data = data~overlay(LinkId,1,8)
		data = data~overlay(DATARPLY,9,8)
		data = data~overlay(lReply,17,2)
		data = data~overlay(lSend,19,2)
		data = data~overlay(SendData,21)

		cSocket~SendData(data)
		end

	return ""                            /* the session can continue          */


::METHOD USRDATA

	expose GLB. cSocket NL
	RC = trace(GLB.TraceOpt)

	say "  * P2P  ("self~name")  USRDATA received from IP address" cSocket~dotAddress "("cSocket~HostName") on" cSocket

	use arg Option, LinkId, lReply

	parse var Option 1 SubOption 5 Data

	SubOption = SubOption~translate
	select
		when SubOption = 'STOP' then do
			return "#>>Shutdown<<#"            /* tell the session to shutdown      */
			end
		when SubOption = 'DISC' then do
			return "#>>End_of_session<<#"
			end
		when SubOption = 'CALL' then do
       	parse var Data Program_Name Remaining_Data
       	Program_Name = strip(Program_Name)
			say "  * P2P  ("self~name")  Starting:" Program_Name
			say "  * P2P  ("self~name")      Parm:" Remaining_Data
--       rc = RxWinExec(Program_Name Remaining_Data)
        	"START /B" Program_Name Remaining_Data "| RXQUEUE"
      
         dlm = '09'x
         SendData = dlm
         do i = 1 by 1 while QUEUED() > 0
         	parse pull Line
         	if cSocket~RemoteData = 'EBCDIC' then Line = a2e(Line)
         	SendData = SendData || Line || dlm
         	end
         if cSocket~RemoteData = 'EBCDIC' then SendData = dlm || a2e(i - 1) || SendData
         											else SendData = dlm || i - 1 || SendData
         	
        	if lReply > 0 then do
      		lSend = SendData~length~d2c(2)
      		lReply = 0~d2c(2)
      		data = ''
      		if cSocket~RemoteData = 'ASCII' then do
      			lSend = lSend~reverse
      			lReply = lReply~reverse
      			DATARPLY = 'DATARPLY'
      			SendData
      			end
      		else do
      			DATARPLY = a2e('DATARPLY')
      			end
      		data = data~overlay(LinkId,1,8)
      		data = data~overlay(DATARPLY,9,8)
      		data = data~overlay(lReply,17,2)
      		data = data~overlay(lSend,19,2)
      		data = data~overlay(SendData,21)
      		cSocket~SendData(data)
      		end
			end
		when SubOption = 'EXEC' then do
       	parse var Data Program_Name Remaining_Data
       	Program_Name = strip(Program_Name)
       	say '         Starting:' Program_Name			
       	say 'Parameters Passed:' Remaining_Data
         rc = RxWinExec(Program_Name Remaining_Data)
      
      	if lReply > 0 then do
      		SendData = 'RxWinExec of program' Program_Name 'returns rc='rc
      		lSend = SendData~length~d2c(2)
      		lReply = 0~d2c(2)
      		data = ''
      		if cSocket~RemoteData = 'ASCII' then do
      			lSend = lSend~reverse
      			lReply = lReply~reverse
      			DATARPLY = 'DATARPLY'
      			SendData
      			end
      		else do
      			DATARPLY = a2e('DATARPLY')
					SendData = a2e(SendData)
      			end
      		data = data~overlay(LinkId,1,8)
      		data = data~overlay(DATARPLY,9,8)
      		data = data~overlay(lReply,17,2)
      		data = data~overlay(lSend,19,2)
      		data = data~overlay(SendData,21)
      		cSocket~SendData(data)
      		end
			end
		otherwise
		end

	return ""                            /* the session can continue          */


::METHOD Shutdown

	expose GLB. cSocket NL                    
	RC = trace(GLB.TraceOpt)


	thisHost = .tcpHost~new
	if thisHost~name = cSocket~Hostname then do 
		cSocket~SendData("Server" thisHost~name "is shutting down!"NL)
		return "#>>Shutdown<<#"
		end          
	cSocket~SendData("You are not authorized to shut down server" thisHost~name"!"NL)
	return ""                            /* the session can continue          */ 


::METHOD Unknown

	expose GLB. cSocket NL
	RC = trace(GLB.TraceOpt)

	use arg Command
                                       /* Were there socket problems?       */ 
	if Command < 0 & command~length > 0 then do  
		Say "Lost client on socket" cSocket "; session closed"
		return "#>>End_of_session<<#"      /* tell the session to end           */ 
		end
	else do                              /* Signal command is unsupported     */
		if arg() = 1 then                  /* Immediate Unknown Command         */
      Command = "UNKNOWN"
		else                               /* Unsup'd command routed to unknown */
		Say "--> Actually processing UNKNOWN command"

/*  cSocket~SendData("Invalid command:" Command || NL) 
    cSocket~SendData("Valid commands are:" CmdList() || NL ) */
		return ""                          /* the session can continue          */ 
		end