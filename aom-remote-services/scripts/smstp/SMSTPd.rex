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
say "AOM Remote Services, SMSTP Server started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

AOMRS_SemName = 'AOMRS_SMSTPd'
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 then do
	say TRXid~Exec 'is already active'
	exit
	end

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then call MSG001 

SC. = Registry~GetPagingServiceCenters
Do i = 1 to SC.0
   RC = CreateQueue(SC.i.QueueName)
	end

Parse Arg Port 
if Port = '' then Port = 25         /* Default server port is 25         */

aServer = .SMSTPServer~new(Port)  
aServer~startAccepting              /* method inherited from "tcpServer" */    
aServer~terminate                   /* terminate all client sessions     */    
aServer~shutdown                    /* shutdown the server               */                    
return

MSG001:	say 'Initialization of WindowsRegistry Class failed'
			exit
	

/****************************************************************************/

::REQUIRES "servers.cls"               /* Load the servers framework        */   
::REQUIRES "security.cls"              /* Load the security framework       */   
::REQUIRES "AOMRS.CLS"


/*--------------------------------------------------------------------------*/
/* SMSTPServer Class definition                                             */
/*--------------------------------------------------------------------------*/
::CLASS SMSTPServer SUBCLASS tcpServer PUBLIC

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

	data = '220 'self~name'  SM(S)TP Server (Version 4.21, by Christian Kulovits 2001) ready '
	say '>' data
	cSocket~SendData(data || NL)

/*--------------------------------------------------------------------------*/
::METHOD name ATTRIBUTE

/*--------------------------------------------------------------------------*/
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
	expose cSocket NL DomainName fromMailAddress toMailAddress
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
/*	If Recipient = '' then do
		data =  '501 Syntax Error. Recipient missing'
		say '>' data
		cSocket~SendData(data || NL)
		drop fromMailAddress
		return ""
		end */
	If Domain = '' then do
		data =  '501 Syntax Error. Missing Domain Name'
		say '>' data
		cSocket~SendData(data || NL)
		drop fromMailAddress
		return ""
		end

	toMailAddress = .list~new

	data = '250 OK - mail from <'fromMailAddress'>'
	say '>' data
	cSocket~SendData(data || NL)

	return ""                            /* the session can continue          */

/*--------------------------------------------------------------------------*/
::METHOD RCPT
  expose cSocket NL toMailAddress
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

	Service = Service~changestr('.',' ')~word(1)
	toMailAddress~insert(Service Number)

	data = '250 OK - Recipient <'MailAddress'> Service <'Service'> Number <'Number'>'
	say '>' data
	cSocket~SendData(data || NL)

 	return ""

/*--------------------------------------------------------------------------*/
::METHOD DATA
	expose cSocket NL DomainName fromMailAddress toMailAddress Service Number MyQueue
	use arg option

	if option \= '' then do
		data = "501 Syntax Error. No Args after 'data' command"
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end


   If toMailAddress~items = 0 then do
      data = '503 No Recipients specified'
		say '>' data
      cSocket~SendData(data || NL)
      return ""
      end

	data = '354 Send data. End by new line with just a ''.'''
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

	Message = ''
	do while Data~length > 0
		Parse var Data Line (NL) Data
/*		say Line */
		Parse var Line Token ':' .
		Token = Token~translate 
		Select
			When Token = 'SUBJECT' then Message = '<'Line~space'>'
			When Token = 'RECEIVED' then nop
			When Token = 'DATE' then nop
			When Token = 'FROM' then nop
			When Token = 'TO' then nop
			When Token = 'CC' then nop
			When Token = 'BCC' then nop
			When Token = 'MIME-VERSION' then fMime = 1
			When Token = 'X-MAILER' then nop
			When Token = 'CONTENT-TYPE' then do
			   do while Line~space~right(1)= ';'
					Parse var Data Line (NL) Data
/*					say Line */
			   	end
			   end
			Otherwise
			if Line \= '.' then Message = Message Line~space
			end
		end
/*	Message = 'From:' fromMailAddress Message */

 	i = toMailAddress~first
 	do toMailAddress~items
 	   MailAddress=toMailAddress[i]
		Parse Var MailAddress Service Number
--		oldQueueName = RxQueue('Set', 'RXQ_SNPP_' || Service )
--		oldQueueName = RxQueue('Set', 'RXQ_SNPP_')
--		Queue Service Number Message
		Data.1 = Service Number Message
		MyQueue~QueueAOMrsQueue(GetSettings('RexxQueuePrefix')'SNPP', 0,, Data.)
 		i = toMAilAddress~next(i)
 		end

	drop fromMailAddress toMailAddress

	data = '250 OK - Mail Delivered'
	say '>' data
	cSocket~SendData(data || NL)
                                         
	return ""

/*--------------------------------------------------------------------------*/
::METHOD NOOP
	expose cSocket NL
	use arg option
	
	if option \= '' then do
		data = "501 Syntax Error. No Args after 'noop' command"
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end

	data = '250 OK'
	say '>' data
	cSocket~SendData(data || NL)
	return ""

/*--------------------------------------------------------------------------*/
::METHOD RSET                          /* Method handling the quit command  */
	expose cSocket NL DomainName fromMailAddress toMailAddress                     
	use arg option
	
	if option \= '' then do
		data = "501 Syntax Error. No Args after 'rset' command"
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end

	drop fromMailAddress toMailAddress

	data = '250 OK - Reset'
	say '>' data
	cSocket~SendData(data || NL)
	return ""

/*--------------------------------------------------------------------------*/
::METHOD HELP                          /* Method handling the quit command  */
	expose cSocket NL                     
	use arg option

	parse source System .

	option = option~translate
	Select
		When option = '' then
			data ="214 - Commands implemented are:"NL ||,
					"214 -    HELO    MAIL    RCPT    DATA    RSET    QUIT    NOOP"NL ||,
					"214 -    HELP"NL ||,
					"214 - Commands not yet implemented are:"NL ||,
					"214 -    QUEU    VRFY    EXPN    VERB    TICK"NL ||,
					"214 -    SEND    SOML    SAML    TURN"NL ||,
					"214 - 'self~name' is running on' System 'operating system"NL ||,
					"214 - For more information try 'HELP <topic>'"
		When option = 'HELO' then
			data ="214 - HELO <Domain-name>"NL ||,
					"214 -    Identify yourself.  Must be used once before a"NL ||,
					"214 -    MAIL, SEND, SOML, or SAML command"
		When option = 'MAIL' then
			data ="214 - MAIL FROM: <Sender-path-address>"NL ||,
					"214 -    Specifies the sender.  May be used once after HELO command"
		When option = 'RCPT' then
			data ="214 - RCPT TO: <Recipient-path-address>"NL ||,
					"214 -     Specifies a recipient.  May be used any number of"NL ||,
					"214 -     times after a MAIL, SEND, SOML, or SAML command"
		When option = 'DATA' then
			data ="214 - DATA"NL ||,
					"214 -     The following data becomes body of the mail/message"NL ||,
					"214 -     End with a "." on a line by itself"NL ||,
					"214 -     Must be used after recipients have been specified"
		When option = 'RSET' then
			data ="214 - RSET"NL ||,
					"214 -     Resets the state of the SM(S)TP connection by aborting"NL ||,
					"214 -     the current mail transaction, and discarding all"NL ||,
					"214 -     MAIL FROM: and RCPT TO: commands previously sent"
		When option = 'QUIT' then
			data ="214 - QUIT"NL ||,
					"214 -     Terminates the SMTP connection"
		When option = 'NOOP' then
			data ="214 - NOOP"NL ||,
					"214 -     Doesn't do anything"
		When option = 'HELP' then
			data ="214 - HELP"NL ||,
					"214 -     Provides help information"
		Otherwise
		data ='504 HELP topic' option 'unknown'
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		End

	data = data"214   End of help information"
	say '>' data
	cSocket~SendData(data || NL)
	return ""

/*--------------------------------------------------------------------------*/
::METHOD QUIT                          /* Method handling the quit command  */
	expose cSocket NL                     
	use arg option
	
/*
221 .... closing connection
501 Syntax Error. No Args after 'quit' command
*/

	if option \= '' then do
		data = "501 Syntax Error. No Args after 'quit' command"
		say '>' data
		cSocket~SendData(data || NL)
		return ""
		end
  
	data = '221 'self~name' closing connection'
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
