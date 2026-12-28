parse source Src
parse arg QueueSuffix .
TRXid = .AOMrsTRX~new(Src, QueueSuffix)
rc = trace(TRXid~TraceOpt)


call SysCls
say ""
say "AOM Remote Services, AF/Operator Peer to Peer Client started at" time() "on" GetDate()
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
mParm~syntax("  AOMrsP2Pc      queue-name-suffix")
mParm~syntax("                 server-name")
mParm~syntax("               [ PORT( port-number ) ]")
mParm~syntax("               [ ALIAS( client-alias-name) ]")
mParm~syntax("               [ ASCII | EBCDIC ]")
mParm~syntax("")

mParm~ident("QUEUE first(ALPHANUM) other(ANY) UPPERCASE prompt('Queue Name Suffix') help('Suffix of Rexx Named Queue')")
mParm~ident("SERVERNM first(ALPHANUM) other(ANY)  prompt('Server Name') help('Name of Peer to Peer Server')")
mParm~keywd("PORTKEYWD default('PORT')")
mParm~name("PORT subfield(PORTFLD)")
mParm~keywd("ALIASKEYWD default('ALIAS')")
mParm~name("ALIAS subfield(ALIASFLD)")
mParm~keywd('REMOTEDATA default(ASCII)')
mParm~name('ASCII')
mParm~name('EBCDIC')

mParm~subf("PORTFLD")
mParm~ident("PORTNUM INTEG default('2089') prompt('Port Number') help('Port Number')")

mParm~subf("ALIASFLD")
mParm~ident("ALIASNM first(ALPHANUM) other(ANY) default('"GetSettings('AOMrsInstance')"') prompt('Alias Name') help('Alias Name of Client Instance')")

mParm~endp

PDL. = mParm~parse(arg(1), 'HELP')
if PDL.SYNTAX > 0 then return


QueueSuffix = PDL.QUEUE.DATA.1
Server = PDL.SERVERNM.DATA.1
Port = PDL.PORTNUM.DATA.1
Alias = PDL.ALIASNM.DATA.1
dType = PDL.REMOTEDATA.DATA


QueueName = GetSettings('RexxQueuePrefix')'P2P_' || QueueSuffix

AOMRS_SemName = left('AOMRS_P2Pc:' || QueueName, 63)
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 then do
	say TRXid~Exec 'is already active for queue' QueueName
	exit
	end

MyQueue = .AOMrsQueue~new(TRXid, QueueName)

client = .AOMP2PClient~new(Server, Port, Alias, dType)
call SetTimer

say 'Waiting on queue' MyQueue~Name

keyWord = ''
do until keyWord = 'QUIT'
	drop Data.
	q. = MyQueue~PullAOMrsQueue()

--	say ''
	say '<< 'q.AOQRC',' q.AOQQNAME',' q.AOQEXEC',' q.AOQCMD',' q.AOQTOD',' q.AOQLINE.0',' q.AOQLINE.1
	do i = 2 to q.AOQLINE.0
		say '<< 'q.AOQLINE.i
		end

	q.AOQRC = 0
	
	if q.AOQCMD \= '' then do
		select
			when q.AOQCMD = 'HEARTBEAT' then do
	         Data = "EXEC AOM$RS '"q.AOQCMD"'"
				RC = client~comsdrcv(Data, 'EXEC', 4096)
        		if RC > 0 then do
        			q.AOQRC = RC
        			Data. = GetHostData(client~output)
        			end
        		else do
        			q.AOQRC = 12
   				Data.0 = 1
        			Data.1 = q.AOQCMD 'command failed'
        			end
				HeartBeat~cancel
				call SetTimer
				end

			when q.AOQCMD = 'PING' then do
  				Data.0 = 1
     			Data.1 = 'PONG'
				end

			otherwise
			q.AOQRC = 8
			Data.0 = 1
			Data.1 = 'Queue command not supported'
			end
		end

	else do
		if q.AOQLINE.0 = 1 then do
         keyWord = q.AOQLINE.1~word(1)~translate
			call ExecRequest      
			end
		else do
			-- invalid structure
			q.AOQRC = 12
			Data.0 = 1
			Data.1 = 'Queue element has an invalid structur, AOQLINE \= 1'
			end
		end
		
  	do i = 1 to Data.0
		say '>>   ' Data.i
  		end

	if q.AOQQNAME \= '' then do
		MyQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
		end
   end 

exit   
            

ExecRequest:

   select 
    	when keyWord == 'START' then do
    		MyName = GetSettings('AOMrsInstance')
    		MyIpAddr = SockGetHostId()
         dlm = '00'x
         Parm = dlm || 'COM1' ||,
                dlm || MyName ||,
                dlm || MyIpAddr ||,
                dlm || '1604' || dlm
         Data = "EXEC AOM$RS 'START LINK "Parm"'"
     		RC = client~comsdrcv(Data, 'EXEC', 4096)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetHostData(client~output)
     			end
     		else do
     			q.AOQRC = 12
     			Data.1 = 'Request failed'
     			end
    		end
   
    	when keyWord == 'PING' then do
         Data = "EXEC AOM$RS 'PING'"
     		RC = client~comsdrcv(Data, 'EXEC', 4096)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetHostData(client~output)
     			end
     		else do
     			q.AOQRC = 12
				Data.0 = 1
     			Data.1 = 'Request failed'
     			end
     		end
   
    	when keyWord == 'KAORORSM' then do
         Data = "EXEC KAORORSM '"q.AOQLINE.1~subword(2)"'"
     		RC = client~comsdrcv(Data, 'EXEC', 32767)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetRSMData(client~output)
     			end
     		else do
     			q.AOQRC = 12
				Data.0 = 1
     			Data.1 = 'Request failed'
     			end
     		end

    	when keyWord == 'CMDRSP' then do
         Data = "EXEC AOM$RS '"zquote(q.AOQLINE.1)"'"
     		RC = client~comsdrcv(Data, 'EXEC', 32767)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetHostData(client~output)
     			end
     		else do
     			q.AOQRC = 12
				Data.0 = 1
     			Data.1 = 'Request failed'
     			end
     		end
   
    	when keyWord == 'WTOR' then do
         rout = 1
         desc = 2
         timeout = 15
         DefaultReply = 'TimedOut'
         ValidReplies = 'YES NO'
         dlm = '00'x
         Parm = dlm || 'AOMRS Test IP/Client' ||,
                dlm || rout ||,
                dlm || desc ||,
                dlm || timeout ||,
                dlm || DefaultReply ||,
                dlm || ValidReplies || dlm
         Data = "EXEC AOM$RS 'WTOR . "Parm"'"
     		RC = client~comsdrcv(Data, 'EXEC', 4096)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetHostData(client~output)
      		end
     		else do
     			q.AOQRC = 12
				Data.0 = 1
     			Data.1 = 'Request failed'
     			end
     		end
   
    	when keyWord == 'WTORT' then do
         rout = 1
         desc = 2
         timeout = 15
         DefaultReply = 'TimedOut'
         ValidReplies = 'YES NO'
         dlm = '00'x
         Parm = dlm || 'AOMRS Test IP/Client' ||,
                dlm || rout ||,
                dlm || desc ||,
                dlm || timeout ||,
                dlm || DefaultReply ||,
                dlm || ValidReplies || dlm
         Data = "EXEC AOM$RS 'WTOR . "Parm"'"
     		RC = client~comsdrcv(Data, 'EXEC', 4096)
     		if RC > 0 then do
     			q.AOQRC = RC
     			Data. = GetHostData(client~output)
	     		end
     		else do
     			q.AOQRC = 12
				Data.0 = 1
     			Data.1 = 'Request failed'
     			end
     		end
   
    	when keyWord == 'QUIT' then do
    		client~shutdown
  			q.AOQRC = 0
			Data.0 = 1
  			Data.1 = 'Request completed'
			HeartBeat~cancel
         end
   
    	otherwise
		Data.0 = 1
		Data.1 = 'Invalid Request'
    	end
	return


GetHostData:

	use arg Packet
	
	parse var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
	if client~RemoteData = 'EBCDIC' then Data = e2a(Data)
	select
		when DataType = "DATARPLY" then do
			parse var Data dlm 2 Data.0 (dlm) Data 
			do i = 1 to Data.0
				parse var Data l (dlm) Data
				Data.i = Data~left(l)~translate(' ', dlm)
				Data = Data~substr(l + 2)
				end
			end
		otherwise
		Data.0 = 2
		Data.1 = "COMSDRCV error," DataType "received"
		Data.2 = Data
		
		end
			

	return Data.


GetRSMData:

	use arg Packet
	
	parse var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data
	if client~RemoteData = 'EBCDIC' then Data = e2a(Data)
	dlm = ';'
	do i = 1 by 1 while Data~length \= 0
		parse var Data l (dlm) Data
		Data.i = l
		end
	Data.0 = i - 1
	
	return Data.


SetTimer: procedure 	expose MyQueue Heartbeat

	Data.1 = 'Heartbeat checking request'
	qCMD = .message~new(MyQueue, 'QueueAOMrsQueue', 'I', MyQueue~Name,,, Data., 'HEARTBEAT')
	atTime = '600'
	Heartbeat = .alarm~new(atTime, qCMD)
	return
	

::REQUIRES "AOMRS.CLS"
::REQUIRES "AOMRSP2P.CLS"
::REQUIRES "PARSE.CLS"
