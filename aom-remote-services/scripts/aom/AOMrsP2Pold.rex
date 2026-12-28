/*--------------------------------------------------------------------------*/
/* REXX                                                                     */
/*    Parameters:                                                           */
/*      Port:   server port number (optional)                               */
/*                                                                          */
/*--------------------------------------------------------------------------*/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, AF/Operator Peer to Peer Server started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end


mParm = .PARSE~new
mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("  AOMrsP2P    [ PORT( port-number ) ]")
mParm~syntax("")

mParm~keywd("PORTKEYWD default('PORT')")
mParm~name("PORT subfield(PORTFLD)")
mParm~subf("PORTFLD")
mParm~ident("PORTNUM INTEG default('1604') prompt('Port Number') help('Port Number')")

mParm~endp

PDL. = mParm~parse(arg(1), 'HELP')
if PDL.SYNTAX > 0 then return

Port = PDL.PORTNUM.DATA.1

aCmdServer = .P2PServer~new(Port)  
aCmdServer~startAccepting              /* method inherited from "tcpServer" */    
aCmdServer~terminate                   /* terminate all client sessions     */    
aCmdServer~shutdown                    /* shutdown the server               */                    

/****************************************************************************/

::REQUIRES "servers.cls"               /* Load the servers framework        */   
::REQUIRES "security.cls"              /* Load the security framework       */   
::REQUIRES "AOMRS.CLS"
::REQUIRES "PARSE.CLS"


/*--------------------------------------------------------------------------*/
/* P2PServer Class definition                                           */
/*--------------------------------------------------------------------------*/
::CLASS P2PServer SUBCLASS tcpServer PUBLIC

/*--------------------------------------------------------------------------*/
::METHOD init
	expose Sessions sSocket port Src.
	use arg Port 
  
	parse source Src.Env Src.Mode Src.Path
	Src.Exec = filespec('name', Src.Path)

	self~init:super(Port)                /* Run the superclass init           */
	Sessions = .bag~new                  /* Create Sessions with no sessions  */                                          

/*--------------------------------------------------------------------------*/
::METHOD NewClient UNGUARDED           /* Over-write superclass method      */    
  expose Sessions Src.
  use arg cSocket, Prefix              /* parm: client socket and prefix    */

say " AFP2P ** Accepted client:" /*client '(' || prefix~word(2) || ')'*/
say " AFP2P   IP address" cSocket~dotAddress "on" cSocket

    prefix = cSocket~ReceiveData
	 Parse var prefix 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data

	 data = ''
	 SendData = 'NAME='Src.Path';REPLY=NO,DATA=ASCII,CLIENTID='cSocket~HostName';'
	 lSend = SendData~length~d2c(2)~reverse
	 data = overlay(LinkId,data,1,8)
	 data = overlay('ID',data,9,8)
	 data = overlay(lReply,data,17,2)
	 data = overlay(lSend,data,19,2)
	 data = overlay(SendData,data,21)

    cSocket~SendData(data)

                                       /* Create a session at server        */ 
  session = .Session~new(self, cSocket, Prefix)
  session~logon(Sessions)              /* and start it                      */
  Sessions~put(session)                /* Put new client socket in Sessions */
                                       /* NewClient must return NOTHING!    */                                   
  return                               /* otherwise it blocks accepting     */
                                       /* new clients!                      */

/*--------------------------------------------------------------------------*/
::METHOD terminate                     /* Terminate the whole server        */
  expose Sessions

  do session over Sessions             /* Logoff all sessions               */      
    session~logoff(Sessions)
  end

/*--------------------------------------------------------------------------*/
/* Session Class definition                                                 */
/*--------------------------------------------------------------------------*/
::CLASS Session

/*--------------------------------------------------------------------------*/
::METHOD init
	expose server cSocket Platform NL
	use arg server, cSocket, prefix      /* Parameters                        */  

	self~name = prefix~word(1)           /* Get the client name from prefix   */
	platform = prefix~word(2)            /* Get the platform id from prefix   */

	if platform = 'LINUX' | platform = 'AIX' then NL = x2c('0a')
	                                         else NL = x2c('0d0a')
                                       
/*--------------------------------------------------------------------------*/
::METHOD name ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD logon 
  expose server cSocket Platform NL
  use arg Sessions           

  processor = .CommandProcessor~new(cSocket, Platform, self~name, NL)
  running = .TRUE                      /* set session active                */
  reply

  do while running                     /* Session handling loop             */ 
    CommandLine = cSocket~ReceiveData  /* Receive command line from client  */
    if \cSocket~stillOpen then leave   /* if problems, end client session   */ 
                                       /* parse into command and options    */
	 Parse Var CommandLine 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
    DataType = DataType~translate~strip /* translate command to upper and    */
    lSend = lSend~reverse~c2d
    lReply = lReply~reverse~c2d
    say "Processing" DataType Data "(client:" self~name")"

    Select
       When Datatype = 'ID' then Processor~ID(Data)
       When Datatype = 'EXEC' then Processor~EXEC(Data, LinkId, lReply)
       When Datatype = 'USRDATA' then Processor~USRDATA(Data, LinkId, lReply)
       Otherwise
       End
                                       /* Create message for the processor  */
/*    Message = .message~new(Processor, DataType, 'I', Data)
    Message~send                       /* now send it to him                */
                                       /* Send end of answer back to client */
    if Message~result = "#>>End_of_session<<#" then do
      self~logoff(Sessions)                /* Logoff this session               */
      leave
    end
                                        /* Initiate server shutdown          */ 
    if Message~result = "#>>Shutdown<<#" then do
                                       /* determine no of sessions running  */
      say "Shutting down" Sessions~makearray~last "sessions!" 
      server~close                     /* close server request queue        */  
      running = .FALSE                 /* switch off session running        */
    end*/
  end

/*--------------------------------------------------------------------------*/
::METHOD logoff UNGUARDED
  expose cSocket Platform NL 
  use arg Sessions           

  sessions~remove(self)                /* Remove the session from sessions  */
  csocket~SendData("#>>End_of_session<<#"NL)
  csocket~Close                        /* Close client's socket             */  

/*--------------------------------------------------------------------------*/
/* CommandProcessor Class definition                                        */
/*--------------------------------------------------------------------------*/
::CLASS CommandProcessor

/*--------------------------------------------------------------------------*/
::METHOD init                          /* Command processor initialisation  */

	expose GLB. cSocket Platform Name NL 
	GLB.TraceOpt = 'o'
	RC = trace(GLB.TraceOpt)

	use arg cSocket, Platform, Name, NL


/*--------------------------------------------------------------------------*/
::METHOD ID
	
	expose GLB. cSocket NL Platform
	RC = trace(GLB.TraceOpt)

	use arg option

	say " AFP2P ID   IP address" cSocket~dotAddress "("cSocket~HostName") on" cSocket

   RC = SignalAOMrsEvent('AOMRS-P2P-ID',,
                         '',,
                         cSocket~HostName,,
                         cSocket~dotAddress,,
                         0,,
                         'AOMRS-P2P-ID' cSocket~HostName cSocket~dotAddress strip(option))
	return ""                            /* the session can continue          */

/*--------------------------------------------------------------------------*/
::METHOD EXEC

	expose GLB. cSocket NL Platform
	RC = trace(GLB.TraceOpt)

	use arg option, LinkId, lReply

 	Parse Var Option Program_Name Remaining_Data
 	Program_Name = strip(Program_Name)
 	Say '         Starting:' Program_Name			
 	Say 'Parameters Passed:' Remaining_Data
 	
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
		lSend = SendData~length~d2c(2)~reverse
		lReply = 0~d2c(2)~reverse
		data = ''
		data = overlay(LinkId,data,1,8)
		data = overlay('DATARPLY',data,9,8)
		data = overlay(lReply,data,17,2)
		data = overlay(lSend,data,19,2)
		data = overlay(SendData,data,21)

		cSocket~SendData(data)
		end

	return ""                            /* the session can continue          */

/*--------------------------------------------------------------------------*/
::METHOD USRDATA
	expose GLB. cSocket NL Platform
	RC = trace(GLB.TraceOpt)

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
       	say '         Starting:' Program_Name			
       	say 'Parameters Passed:' Remaining_Data
--       rc = RxWinExec(Program_Name Remaining_Data)
        	"START /B" Program_Name Remaining_Data "| RXQUEUE"
      
         dlm = '09'x
         SendData = dlm
         do i = 1 by 1 while QUEUED() > 0
         	parse pull Line
         	SendData = SendData || Line || dlm
         	end
         SendData = dlm || i - 1 || SendData
         	
        	if lReply > 0 then do
      		lSend = SendData~length~d2c(2)~reverse
      		lReply = 0~d2c(2)~reverse
      		data = ''
      		data = overlay(LinkId,data,1,8)
      		data = overlay('DATARPLY',data,9,8)
      		data = overlay(lReply,data,17,2)
      		data = overlay(lSend,data,19,2)
      		data = overlay(SendData,data,21)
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
      		lSend = SendData~length~d2c(2)~reverse
      		lReply = 0~d2c(2)~reverse
      		data = ''
      		data = overlay(LinkId,data,1,8)
      		data = overlay('DATARPLY',data,9,8)
      		data = overlay(lReply,data,17,2)
      		data = overlay(lSend,data,19,2)
      		data = overlay(SendData,data,21)
      		cSocket~SendData(data)
      		end
			end
		otherwise
		end

	return ""                            /* the session can continue          */

/*--------------------------------------------------------------------------*/
::METHOD Shutdown                     /* Method handling shutdown command  */  
	expose GLB. cSocket NL                    
	RC = trace(GLB.TraceOpt)

	thisHost = .tcpHost~new
	if thisHost~name = cSocket~Hostname then do 
		cSocket~SendData("Server" thisHost~name "is shutting down!"NL)
		return "#>>Shutdown<<#"            /* tell the session to shutdown      */
		end          
	cSocket~SendData("You are not authorized to shut down server" thisHost~name"!"NL)
	return ""                            /* the session can continue          */ 

/*--------------------------------------------------------------------------*/
::METHOD Unknown                       /* Method handling all unknown cases */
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
    cSocket~SendData("Valid commands are:" cmdlist() || NL ) */
		return ""                          /* the session can continue          */ 
		end

/*--------------------------------------------------------------------------*/
::ROUTINE cmdlist                      /* Generic fct providing cmdList     */
                                       /* define set of hidden commands     */
  hiddenCmds = .set~of("UNKNOWN", "INIT") 
                                       /* get instance methods of class     */
  commandSupplier = .CommandProcessor~methods(.nil)
  cmds = commandSupplier~index         /* get first command from supplier   */ 
  commandSupplier~next                 /* move to the next supplier entry   */ 

  do while commandSupplier~available   /* process all supplier entries      */
    cmd = commandSupplier~index        /* get command from the supplier     */
    if \hiddenCmds~hasindex(cmd) then  /* if a hidden command, skip         */
      cmds = cmds"," cmd               /* include this command in the list  */
    commandSupplier~next               /* move to the next supplier entry   */ 
  end
  return cmds                          /* return the list of commands       */
