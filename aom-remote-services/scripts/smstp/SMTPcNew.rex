/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

--signal on halt
--  signal on syntax

call SysCls
say ""
say "AOM Remote Services, SMTP Client started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

mParm = .SMTPcParse~new

mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("  SMTPc     START          HOST( host-name )")
mParm~syntax("                         [ PORT( port-number ) ]")
mParm~syntax("")
mParm~syntax("            SEND           TO( email-address )")
mParm~syntax("                           FROM( from-destination )")
mParm~syntax("                           SUBJECT( subject-title )")
mParm~syntax("                           DATA( data-text )")
mParm~syntax("                         [ CC( copy-destination ) ]")
mParm~syntax("                         [ BCC( copy-destination ) ]")
mParm~syntax("                         [ ATTACH( attachment-name ) ]")
mParm~syntax("                         [ HOST( host-name ) ]")
mParm~syntax("                         [ PORT( port-number ) ]")
mParm~syntax("")
mParm~syntax("            STOP")
mParm~syntax("")

mParm~rsvwd("MODE default(START) help('Processing Mode')")
mParm~name("START subcmd(STARTMODE)")
mParm~name("STOP")
mParm~name("SEND  subcmd(SENDMODE)")

mParm~subf('STARTMODE')
mParm~keywd('HOSTKWD default(HOST)')
mParm~name('HOST subfield(HOSTSF)')
mParm~keywd('PORTKWD default(PORT)')
mParm~name('PORT subfield(PORTSF)')

mParm~subf("SENDMODE")
mParm~keywd("TOKWD default(TO)")
mParm~name("TO subfield(TOSF)")
mParm~keywd("FROMKWD default(FROM)")
mParm~name("FROM subfield(FROMSF)")
mParm~keywd("CCKWD")
mParm~name("CC subfield(CCSF)")
mParm~keywd("BCCKWD")
mParm~name("BCC subfield(BCCSF)")
mParm~keywd("SUBJECTKWD")
mParm~name("SUBJECT subfield(SUBJECTSF)")
mParm~keywd("DATAKWD")
mParm~name("DATA subfield(DATASF)")
mParm~keywd("ATTACHKWD")
mParm~name("ATTACH subfield(ATTACHSF)")
mParm~keywd('HOSTKWD')
mParm~name('HOST subfield(HOSTSF)')
mParm~keywd('PORTKWD default(PORT)')
mParm~name('PORT subfield(PORTSF)')

mParm~subf('HOSTSF')
mParm~ident("HOST first(ALPHANUM) other(ANY) prompt('Host Name') help('Host Name or dotted IP Address of the SMTP Server')")
mParm~subf('PORTSF')
mParm~ident("PORT INTEG default(25) prompt('Port Number') help('Port Number for the IP Connection to the SMTP Server')")

mParm~subf('TOSF')
mParm~ident("TO first(ALPHANUM) other(ANY) list prompt('TO email destination') help('eMail address of primary destination')")
mParm~subf('FROMSF')
mParm~ident("FROM first(ALPHANUM) other(ANY) prompt('FROM email address') help('eMail address of sender')")
mParm~subf('CCSF')
mParm~ident("CC first(ALPHANUM) other(ANY) list prompt('CC email destination') help('eMail address of copy destination')")
mParm~subf('BCCSF')
mParm~ident("BCC first(ALPHANUM) other(ANY) list prompt('BCC email destination') help('eMail address of black carbon copy destination')")
mParm~subf('SUBJECTSF')
mParm~posit("SUBJECT QSTRING prompt('Subject Value') help('Text of email subject title')")
mParm~subf('DATASF')
mParm~posit("DATA QSTRING prompt('Data Value') help('Text of email body')")
mParm~subf('ATTACHSF')
mParm~ident("ATTACH CHAR list validck(VerifyFileName) prompt('Attachment Name') help('Full quallified name of email attachment')")

mParm~endp

PDL. = mParm~parse(arg(1), 'NOTRACE PROMPT MSG HELP')

select
	when PDL.SYNTAX = 0 then do
		say 'Command accepted, please wait ...'
		end
	when PDL.SYNTAX = 4 then do
		-- ? entered 
		return
		end
	otherwise
	say 'Parse failed with return code' PDL.SYNTAX
	return
	end

RxqPrefix = GetSettings('RexxQueuePrefix')
QueueName = RxqPrefix'SMTP'

ProcMode = PDL.MODE.DATA
NL = x2c('0d0a')

select
   when ProcMode = 'START' then do
      smtpQueue = .AOMrsQueue~new(TRXid, QueueName)
      mParm~DisableKeyWordName('MODE', 'START')
      mParm~DisableKeyWordName('MODE', 'STOP')
      
      SMTP.HostName = PDL.HOST.DATA.1
      SMTP.PortNumber = PDL.PORT.DATA.1

		say 'SMTP Client now listening to queue' smtpQueue~Name
      do forever
     		drop Data.
     		do 5
     			if smtpQueue~queued > 0 then leave
     			end
--			if var(SMTPc) then call DisconnectClient
			if SMTPc = "The tcpClient class" then call DisconnectClient
			
      	q. = smtpQueue~PullAOMrsQueue(-1)
      
      	if q.AOQCMD \= '' then do
      		say q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')'
      		select
      			when q.AOQCMD~translate = 'STOP' then do
  	            	Data.0 = 1
  	            	Data.1 = "SMTP Client is stopping ...."
        				say Data.1
      				if q.AOQQNAME \= '' then do
   	      			smtpQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
   	      			end
         			exit
	     				end
      			otherwise
            	Data.0 = 1
            	Data.1 = "Invalid Queue Command:" q.AOQCMD
     				say Data.1
    				if q.AOQQNAME \= '' then do
  	      			smtpQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
  	      			end
      			end
      		iterate
      		end
      
      	if q.AOQLINE.0 > 0 then do
      		PDL. = mParm~parse(q.AOQLINE.1, 'NOPROMPT NOMSG HELP')
            select
            	when PDL.SYNTAX = 0 then do
            		-- PARSE completed successfully
               	if PDL.MODE.DATA = 'SEND' then do
                     if wordpos('PRESENT', PDL.HOST.FLAGS) > 0 then SMTP.HostName = PDL.HOST.DATA.1
                     SMTP.PortNumber = PDL.PORT.DATA.1
               		Data. = SendMail(SMTP.HostName, SMTP.PortNumber)
               		end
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
      			smtpQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
      			end
          	end
      	end
   	end

   when ProcMode = 'STOP' then do
      smtpQueue = .AOMrsQueue~new(TRXid, QueueName)
		Data.1 = Parms
   	smtpQueue~QueueAOMrsQueue(, 0,, Data., 'STOP')
   	say 'STOP command completed !'
		end

   when ProcMode = 'SEND' then do
      if wordpos('PRESENT', PDL.HOST.FLAGS) > 0 then do
      	SMTP.HostName = PDL.HOST.DATA.1
      	SMTP.PortNumber = PDL.PORT.DATA.1
			Data. = SendMail(SMTP.HostName, SMTP.PortNumber)
			call DisconnectClient
			end
		else do
			c = "SEND TO("
			do i = 1 to PDL.TO.DATA.0
			   c = c PDL.TO.DATA.i
			   end
			c = c")"
			c = c" SUBJECT('"PDL.SUBJECT.DATA.1"')"				
			c = c" DATA('"PDL.DATA.DATA.1"')"				

			if wordpos('PRESENT', PDL.FROM.FLAGS) > 0 then do
				c = c" FROM("PDL.FROM.DATA.1")"
   			end

			if wordpos('PRESENT', PDL.CC.FLAGS) > 0 then do
				c = c" CC("
   			do i = 1 to PDL.CC.DATA.0
   			   c = c PDL.CC.DATA.i
   			   end
   			c = c")"
   			end
				
			if wordpos('PRESENT', PDL.BCC.FLAGS) > 0 then do
				c = c" BCC("
   			do i = 1 to PDL.BCC.DATA.0
   			   c = c PDL.BCC.DATA.i
   			   end
   			c = c")"
   			end

			if wordpos('PRESENT', PDL.ATTACH.FLAGS) > 0 then do
				c = c" ATTACH("
   			do i = 1 to PDL.ATTACH.DATA.0
   			   c = c PDL.ATTACH.DATA.i
   			   end
   			c = c")"
   			end

	      smtpQueue = .AOMrsQueue~new(TRXid, QueueName)
			Data.1 = c
	   	smtpQueue~QueueAOMrsQueue(, 0,, Data.)
	   	end

--	   say 'SEND command completed !'
		end

   end

return


ConnectClient:

	rc = trace(TRXid~TraceOpt)
say "Connect Client"
	SMTP.ClientName = GetSettings('AOMrsInstance')

	SMTPc = .TCPClient~new(SMTP.HostName, SMTP.PortNumber, SMTP.ClientName)
	if SMTPc~connected then do
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   
   	Line = "HELO "SMTP.ClientName
   	say "<< " Line
   	RC = SMTPc ~send(Line || NL)
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   	end
	
	return SMTPc

SendMail:
	RC = trace(TRXid~TraceOpt)

	drop Data.
   Data.0 = 0

	if SMTPc <> "The tcpClient class" then call ConnectClient
	if SMTPc~connected then do
   	Line = "MAIL FROM: <"PDL.FROM.DATA.1">"
   	say "<< " Line
   	RC = SMTPc ~send(Line || NL)
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   	
   	do i = 1 to PDL.TO.DATA.0 
   		Line = "RCPT TO: <"PDL.TO.DATA.i">"
   		say "<< " Line
   		RC = SMTPc ~send(Line || NL)
   		RC = SMTPc~receive
   		output = SMTPc~output
   		say ">> " output
   		end
   	
   	do i = 1 to PDL.CC.DATA.0 
   		Line = "RCPT TO: <"PDL.CC.DATA.i">"
   		say "<< " Line
   		RC = SMTPc ~send(Line || NL)
   		RC = SMTPc~receive
   		output = SMTPc~output
   		end
   
   	do i = 1 to PDL.BCC.DATA.0 
   		Line = "RCPT TO: <"PDL.BCC.DATA.i">"
   		say "<< " Line
   		RC = SMTPc ~send(Line || NL)
   		RC = SMTPc~receive
   		output = SMTPc~output
   		end
   
   	Line = "DATA"
   	say "<< " Line
   	RC = SMTPc~send(Line || NL)
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   
   	RC = SMTPc~send("Date: "date()  time('N') "LCL"NL)
   	RC = SMTPc~send("From: <"PDL.FROM.DATA.1">"NL)
   	do i = 1 to PDL.TO.DATA.0 
   		RC = SMTPc~send("To: <"PDL.TO.DATA.i">"NL)
   		end
   	do i = 1 to PDL.CC.DATA.0 
   		RC = SMTPc~send("Cc: <"PDL.CC.DATA.i">"NL)
   		end
   --	do i = 1 to PDL.BCC.DATA.0 
   --		RC = SMTPc~send("BCc: <"PDL.BCC.DATA.i">"NL)
   --		end
   	RC = SMTPc~send("Subject: "PDL.SUBJECT.DATA.1||NL)
   
   	boundary = '---- =_NextPart_000_Kulo_was_here_010.036'
   	SMTPc~send("Mime-Version: 1.0"NL)
   	SMTPc~send('Content-Type: multipart/mixed; boundary="'boundary'"'NL||NL)
   	SMTPc~send("This message is in MIME format. Since your mail reader does not understand"NL)
   	SMTPc~send("this format, some or all of this message may not be legible."NL' 'NL)
   
   	SMTPc~send('--'boundary||NL)
   	SMTPc~send('Content-Type: text/plain; charset="us-ascii"'NL)
   	SMTPc~send('Content-Transfer-Encoding: 7bit'NL||NL)
   
   	do i = 1 to PDL.DATA.DATA.0 
   		RC = SMTPc~send(PDL.DATA.DATA.i || NL)
   		end
   
   	if wordpos('PRESENT', PDL.ATTACH.FLAGS) > 0 then do
   		do i = 1 to PDL.ATTACH.DATA.0
   			f = .stream~new(PDL.ATTACH.DATA.i)
   			f~open('READ SHARED')
   			if RESULT = 'READY:' then do
      			m = f~charin(1,f~chars)
      			f~close
      			SMTPc~send('--'boundary||NL)
      			SMTPc~send('Content-Type: application/octet-stream; name="'filespec('name',PDL.ATTACH.DATA.i)'"'NL)
      			SMTPc~send('Content-Transfer-Encoding: 7bit'NL||NL)			
      			SMTPc~send(m||NL)
      			drop f m
      			end
      		else do
            	SMTPc~send('--'boundary||NL)
            	SMTPc~send('Content-Type: text/plain; charset="us-ascii"'NL)
            	SMTPc~send('Content-Transfer-Encoding: 7bit'NL||NL)
            	SMTPc~send('File' PDL.ATTACH.DATA.i 'failed to attach !!!'NL)
      			end
   			end
   		end
   
   	SMTPc~send('--'boundary||NL'.'NL)
   --	RC = SMTPc~send(NL'.'NL)
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   	end
	
  	Data.0 = 1
  	Data.1 = 'Command' Command 'completed with rc =' cc

	return Data.

DisconnectClient:
	RC = trace(TRXid~TraceOpt)
say "Disconnect Client"
	if SMTPc~connected then do
   	Line = "QUIT"
   	say "<< " Line
   	RC = SMTPc~send(Line || NL)
   	RC = SMTPc~receive
   	output = SMTPc~output
   	say ">> " output
   	SMTPc~shutdown
   	end
	drop SMTPc
	
	return

::REQUIRES 'AOMRS.CLS'
::REQUIRES 'PARSE.CLS'
::REQUIRES "CLIENTS.CLS"

::CLASS SMTPcParse SUBCLASS parse

::METHOD init

	expose GLB.

	GLB.TraceOpt = 'O'
	self~init:super
	
::METHOD VerifyFileName

	expose GLB.

	RC = trace(GLB.TraceOpt)
	
	use arg PCL., x, argFileName
		
	f = .stream~new(argFileName)
	f~open('READ SHARED')

	if RESULT = 'READY:' then do
		f~close
		drop f
		return 0
		end
	else do
		ValMsg = 'Invalid File Name, cannot open file' argFileName 'rc='f~description
		drop f
		return 4 ValMsg
		end

