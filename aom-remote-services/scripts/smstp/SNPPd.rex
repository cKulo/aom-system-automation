/*--------------------------------------------------------------------------*/
/* Object REXX                                                              */
/*    Parameters:                                                           */
/*      Port:   server port number (optional)                               */
/*                                                                          */
/*--------------------------------------------------------------------------*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

say ""
say "AOM Remote Services, SNPP Server started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

AOMRS_SemName = 'AOMRS_SNPPd'
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 then do
	say TRXid~Exec 'is already active'
	exit
	end

--SNPPQueue = .AOMrsQueue~new(TRXid, GetSettings('RexxQueuePrefix')'SNPP')
SNPPQueue = .AOMrsQueue~new(TRXid, GetSettings('RexxQueuePrefix')'CC')

Parse Arg Port 
if Port = '' then Port = 444         /* Default server port is 444         */

aServer = .SNPPServer~new(Port)
aServer~startAccepting              /* method inherited from "tcpServer" */    
aServer~terminate                   /* terminate all client sessions     */    
aServer~shutdown                    /* shutdown the server               */                    

/****************************************************************************/

::REQUIRES "servers.cls"               /* Load the servers framework        */   
::REQUIRES "security.cls"              /* Load the security framework       */   
::REQUIRES "winsystm.cls"
::REQUIRES "AOMRS.CLS"


/*--------------------------------------------------------------------------*/
/* SNPPServer Class definition                                             */
/*--------------------------------------------------------------------------*/
::CLASS SNPPServer SUBCLASS tcpServer PUBLIC

/*--------------------------------------------------------------------------*/
::METHOD init
  expose Sessions sSocket port
  use arg  Port

  self~init:super(Port)                /* Run the superclass init           */
  Sessions = .bag~new                  /* Create Sessions with no sessions  */                                          

/*--------------------------------------------------------------------------*/
::METHOD NewClient UNGUARDED           /* Over-write superclass method      */    
  expose Sessions 
  use arg cSocket                      /* parm: client socket and prefix    */

  session = .Session~new(self, cSocket)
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
  expose server cSocket NL
  use arg server, cSocket      /* Parameters                        */  

  self~name = cSocket~HostName         /* Get the client name               */

  if platform = 'LINUX' | platform = 'AIX' then
    NL = x2c('0a')                     /* 'new line' character for UNIX     */   
  else
    NL = x2c('0d0a')                 /* 'new line' characters for nonUNIX */   
                                       
/*--------------------------------------------------------------------------*/
::METHOD name ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD logon 
  expose server cSocket NL
  use arg Sessions           
                                       /* create a command processor        */
  processor = .CommandProcessor~new(cSocket, self~name, NL)
  running = .TRUE                      /* set session active                */
  
  reply

  CommandLine = ''
  do while running                     /* Session handling loop             */ 
    CommandLine = CommandLine || cSocket~ReceiveData  /* Receive command line from client  */
    if \cSocket~stillOpen then leave   /* if problems, end client session   */ 
    if CommandLine~right(NL~length) = NL then do
                                       /* parse into command and options    */
      CommandLine = CommandLine~substr(1,CommandLine~length-NL~length)
      Parse Var CommandLine Command Parameter
   	  Command = Command~translate~strip  /* translate command to upper and    */
      say '<' CommandLine

                                       /* Create message for the processor  */
      Message = .message~new(Processor, Command, 'I', Parameter)
      Message~send                       /* now send it to him                */
                                       /* Send end of answer back to client */
      if Message~result = "DISCONNECT" then do
        self~logoff(Sessions)                /* Logoff this session               */
        leave
        end
                                        /* Initiate server shutdown          */ 
      if Message~result = "SHUTDOWN" then do
                                         /* determine no of sessions running  */
        say "Shutting down" Sessions~makearray~last "sessions!" 
        server~close                     /* close server request queue        */  
        running = .FALSE                 /* switch off session running        */
        end
     CommandLine = ''
     end
  end

/*--------------------------------------------------------------------------*/
::METHOD logoff UNGUARDED
  expose cSocket NL 
  use arg Sessions           

  sessions~remove(self)                /* Remove the session from sessions  */
  csocket~Close                        /* Close client's socket             */  

/*--------------------------------------------------------------------------*/
/* CommandProcessor Class definition                                        */
/*--------------------------------------------------------------------------*/
::CLASS CommandProcessor

/*--------------------------------------------------------------------------*/
::METHOD init                          /* Command processor initialisation  */
  expose cSocket Name NL MyQueue
  use arg cSocket, Name, NL

	thisHost = .tcpHost~new
	self~name = thisHost~name
	
	parse source Src
	TRXid = .AOMrsTRX~new(Src)
	MyQueue = .AOMrsQueue~new(TRXid)

	data = '220 'self~name'  SNPP Server (Version 3.2, by Christian Kulovits 2001) ready '
	say '>' data
	cSocket~SendData(data || NL)

/*--------------------------------------------------------------------------*/
::METHOD name ATTRIBUTE


/*--------------------------------------------------------------------------*/
::METHOD PAGER
  use arg Option
  return self~PAGE(Option)
::METHOD PAGE

	expose cSocket NL PagerId L1.
	use arg Number

	Number =space(Number,0)
	
	If verify(Number, '0123456789') > 0 then do
		data =  '550 Error, Pager ID not numeric'
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end

	PagerId = .list~new
	PagerId~insert(Number)

	L1.PAGE = 1
	
	data = '250 OK - Pager ID Accepted  <'Number'>'
	say '>' data
	cSocket~SendData(data || NL)

 	return ""

/*--------------------------------------------------------------------------*/
::METHOD MESSAGE
  use arg Option
  return self~MESS(Option)
::METHOD MESS
	expose cSocket NL MsgText L1.
	use arg MsgText

	If L1.MESS = 1 then do
      data = '503 Error, Message Already Entered'
		say '>' data
      cSocket~SendData(data || NL)
      return ""
      end

	MsgLimit = 256
	If MsgText~length > MsgLimit then do
      data = '550 Error, Message Length Exceeds Limit of' MsgLimit 'Characters'
		say '>' data
      cSocket~SendData(data || NL)
      return ""
		end
	
	L1.MESS = 1
	
	data = '250 OK - Message Accepted'
	say '>' data
	cSocket~SendData(data || NL)
                                         
	return ""

/*--------------------------------------------------------------------------*/
::METHOD SEND
	expose cSocket NL PagerId MsgText L1. MyQueue

   If L1.PAGE \= 1 | L1.MESS \= 1 then do
      data = '503 Error, Pager ID or Message Incomplete'
		say '>' data
      cSocket~SendData(data || NL)
      return ""
      end

 	do Number over PagerId
		Data.1 = Number MsgText
--    MyQueue~QueueAOMrsQueue(GetSettings('RexxQueuePrefix')'SNPP', 0,, Data.)
      MyQueue~QueueAOMrsQueue(GetSettings('RexxQueuePrefix')'CC', 0,, Data., 'SMS')
 		end

	drop PagerId L1.

	data = '250 OK - Message Sent Successfully'
	say '>' data
	cSocket~SendData(data || NL)
                                         
	return ""

/*--------------------------------------------------------------------------*/
::METHOD DATA
	expose cSocket NL MsgText L1.
	use arg option

	if option \= '' then do
		data = "501 Syntax Error. No Args after 'data' command"
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end

	data = "354 Send Data. End with a new line with just a '.'"
	say '>' data
	cSocket~SendData(data || NL)
  
	Data = ''
	do while cSocket~stillOpen             /* Session handling loop             */ 
		Data = Data || cSocket~ReceiveData  /* Receive command line from client  */
		if \cSocket~stillOpen then do       /* if problems, end client session   */ 
			Say "Lost client on socket" cSocket "; session closed"
			return "DISCONNECT"              /* tell the session to end           */ 
			end
		if Data~right(NL~length * 2 + 1) = NL'.'NL then leave
		end

	MsgText = Data
	
	L1.MESS = 1
	data = '250 OK - Data Accepted'
	say '>' data
	cSocket~SendData(data || NL)
                                         
	return ""

/*--------------------------------------------------------------------------*/
::METHOD RESET
  use arg Option
  return self~RESE(Option)
::METHOD RESE

	expose cSocket NL PagerId L1.
	use arg option
	
	drop PagerId L1.

	data = '250 OK - Reset'
	say '>' data
	cSocket~SendData(data || NL)
	return ""

/*--------------------------------------------------------------------------*/
::METHOD HELP                          /* Method handling the quit command  */
	expose cSocket NL                     
	use arg option

--	System = SysVersion()
	parse source System .

	option = option~translate
	Select
		When option = '' then
			data ="214 - SNPP - Version 3:"NL ||,
					"214 - Level 1:"NL ||,
					"214 -    PAGEr   MESSage RESEt   SEND    QUIT    HELP"NL ||,
					"214 -"NL ||,
					"214 - Level 2 Minimum Extensions:"NL ||,
					"214 -    DATA"NL ||,
					"214 -"NL ||,
					"214 - Level 2 Optional Extensions:"NL ||,
					"214 -"NL ||,
					"214 - Level 3:"NL ||,
					"214 -    not implemented"NL ||,
					"214 -"NL ||,
					"214 - "self~name" is running on" System "operating system"NL ||,
					"214 - For more information try 'HELP <topic>'"
		When option = 'PAGER' |,
		     option = 'PAGE' then
			data ="214 - PAGEr <Pager ID>"NL ||,
					"214 -     The PAGEr command submits a Pager ID (PID) number, for"NL ||,
					"214 -     inclusion in the next messaging transaction. Multiple"NL ||,
					"214 -     recipients per message are supported."
		When option = 'MESSAGE' |,
		     option = 'MESS' then
			data ="214 - MESSage <Alpha or Numeric Message>"NL ||,
					"214 -     The MESSage commmand specifies a single-line message."
		When option = 'RESET' |,
		     option = 'RESE' then
			data ="214 - RESEt"NL ||,
					"214 -     the RESEt command clears already entered information from"NL ||,
					"214 -     the server session, resetting it to the state of a freshly"NL ||,
					"214 -     opened connection."
		When option = 'SEND' then
			data ="214 - SEND"NL ||,
					"214 -    The SEND command finalizes the current transaction, and"NL ||,
					"214 -    processes the page to the paging terminal"
		When option = 'DATA' then
			data ="214 - DATA"NL ||,
					"214 -     The DATA Command is an alternate form of the MESSage command,"NL ||,
					"214 -     allowing for multiple line delivery of a message to the "NL ||,
					"214 -     paging terminal."NL ||,
					"214 -     End with a "." on a line by itself"
		When option = 'QUIT' then
			data ="214 - QUIT"NL ||,
					"214 -     The QUIT command terminates the current session"
		When option = 'HELP' then
			data ="214 - HELP"NL ||,
					"214 -     Provides help information"
		Otherwise
		data ='504 HELP topic' option 'unknown'
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		End

	data = data || NL || "214   End of help information"NL || "250 OK"
	say '>' data
	cSocket~SendData(data || NL)
	return ""

/*--------------------------------------------------------------------------*/
::METHOD QUIT

	expose cSocket NL                     

	data = '221 OK, Goodbye'
	say '>' data
	cSocket~SendData(data || NL)
  
	return "DISCONNECT"

/*--------------------------------------------------------------------------*/
::METHOD SHUTDOWN                      /* Method handling shutdown command  */  
  expose cSocket NL                    

  if self~name = cSocket~Hostname then do 
    cSocket~SendData("Server" self~name "is shutting down!"NL)
    return "SHUTDOWN"            /* tell the session to shutdown      */
  end          
  cSocket~SendData("You are not authorized to shut down server" self~name"!"NL)

  return "SHUTDOWN"            /* tell the session to shutdown      */
  return ""                            /* the session can continue          */ 

/*--------------------------------------------------------------------------*/
::METHOD UNKNOWN                       /* Method handling all unknown cases */
	expose cSocket NL
	use arg Command
                                       /* Were there socket problems?       */ 
	if Command < 0 & command~length > 0 then do  
		Say "Lost client on socket" cSocket "; session closed"
		return "DISCONNECT"      /* tell the session to end           */ 
		end
	else do                              /* Signal command is unsupported     */
		if arg() = 1 then                  /* Immediate Unknown Command         */
			Command = "<UNKNOWN>"

		data ="500 Unknown command, '"Command"'"
		say '>' data
		cSocket~SendData(data || NL) 
		return ""                          /* the session can continue          */ 
		end

::CLASS DUMMY
---------------------------------------------------------------*/
::METHOD HELO                          /* Method handling hello command     */ 
	expose cSocket Name NL DomainName
	use arg option

/*	
501 Syntax Error. Domain name missing
*/
	if option = '' then do
		data = '501 Syntax Error. Domain name missing'
		say '>' data
	   cSocket~SendData(data || NL)
	   drop DomainName
	   return ""
	   end
	   
	DomainName = option
  	data = "250 "self~name" is my domain name. HELO from "Name
	say '>' data
   cSocket~SendData(data || NL)
	
	return ""                            /* the session can continue          */ 

/*--------------------------------------------------------------------------*/
::METHOD MAIL                          /* Method handling the Start command */ 
	expose cSocket NL DomainName fromMailAddress PagerId
	use arg option

/*
501 Syntax Error. Special chars only with Escape Char
501 Syntax Error. Missing Domain Name
501 Syntax Error. Must use 'MAIL FROM:'
501 Syntax Error. Start Path name with '<'
501 Syntax Error. Unexpected Token ''
503 Sender already specified
503 'HELO' must be first command in session
*/
   If \var('DomainName') then do
      data = "503 'HELO' must be first command in session"
		say '>' data
      cSocket~SendData(data || NL)
      return ""
      end

   If var('fromMailAddress') then if fromMailAddress \= '' then do
      data = '503 Sender already specified'
		say '>' data
      cSocket~SendData(data || NL)
      return ""
      end

 	Parse Upper Var Option 'FROM:' '<' fromMailAddress '>'

 	Parse Var fromMailAddress Recipient '@' Domain
  	If Recipient = '' then do
		data =  '501 Syntax Error. Recipient missing'
		say '>' data
		cSocket~SendData(data || NL)
		drop fromMailAddress
		return ""
		end
	If Domain = '' then do
		data =  '501 Syntax Error. Missing Domain Name'
		say '>' data
		cSocket~SendData(data || NL)
		drop fromMailAddress
		return ""
		end

	PagerId = .list~new

	data = '250 OK - mail from <'fromMailAddress'>'
	say '>' data
	cSocket~SendData(data || NL)

	return ""                            /* the session can continue          */

/*--------------------------------------------------------------------------*/
::METHOD RCPT
  expose cSocket NL PagerId Service
  use arg option

/*
501 Syntax Error. Recipient not numeric
501 Syntax Error. Missing Domain Name
501 Syntax Error. ':' Expected in Path Name
501 Syntax Error. Must use 'RCPT TO:'
503 'HELO' must be first command in session
*/
 	Parse Upper Var Option 'TO:' '<' MailAddress '>'

 	Parse Var MailAddress Number '@' Service
	If verify(Number, '0123456789') > 0 then do
		data =  '501 Syntax Error. Recipient not numeric'
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end
	If Service = '' then do
		data =  '501 Syntax Error. Missing Domain Name'
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end

	PagerId~insert(MailAddress)

	Service = Service~changestr('.',' ')~word(1)
	data = '250 OK - Recipient <'MailAddress'> Service <'Service'> Number <'Number'>'
	say '>' data
	cSocket~SendData(data || NL)

 	return ""
