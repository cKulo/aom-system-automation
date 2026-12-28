/*REXX*********************************************************************/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

say ""
say "AOM Remote Services, SMS Server started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

winmgr = .WindowsManager~new

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

AOMRS_SemName = 'AOMRS_SMSServer'
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 then do
	say TRXid~Exec 'is already active'
	exit
	end

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then call MSG001 

SMSsrv.COMport       = Registry~GetPagingServicesDefault("COMport")
SMSsrv.QueueName     = Registry~GetPagingServicesDefault("QueueName")
QueueWaitTime        = Registry~GetPagingServicesDefault("QueueWaitTime")

SC. = Registry~GetPagingServiceCenters


say '*** smsServer starting'
say '*** smsServer is using default port' SMSsrv.COMport
say '    Enter ''Ctrl-c'' to shutdown server'

SRVQueue = .AOMrsQueue~new(TRXid,SMSsrv.QueueName)
	
Do i = 1 to SC.0
	SC.i.Queue = .AOMrsQueue~new(TRXid,SC.i.QueueName)
	select
		when SC.i.Protocol = 'TAP' then do
			SC.i.Method = .TAP~new(SC.i.Description, SC.i.Name, SC.i.Number)
			end
		otherwise 
		call MSG003 SC.i.Protocol SC.i.Name
		exit
		end
	end

--signal on halt
--signal on syntax

say '*** smsServer is waiting for requests'

WaitTime = 0
Do forever
	parse value GetRunTimeOptions(TRXid~Exec, 'TraceOption') with rc TraceOption
	if rc = 0 then do
	   rc = trace(TraceOption)
	   end

   q. = SRVQueue~PullAOMrsQueue(WaitTime, 'Queue wait time expired')
	WaitTime = QueueWaitTime
	if q.AOQRC = 0 then do
		queued = SRVQueue~queued + 1
		say queued 'Message(s) queued on' SRVQueue~Name 'for processing'
		do while q.AOQRC = 0
	   	parse var q.AOQLINE.1 Number Message
			Number = Number~changestr('+43','0')
   		do i = 1 to SC.0
   			AreaCodes = SC.i.AreaCode
   			do until AreaCodes = ''
   				parse var AreaCodes curAreaCode '00'x AreaCodes
   			   if curAreaCode \= '' then
   			   if curAreaCode = left(Number,length(curAreaCode)) then do
	      			SRVQueue~RequeueAOMrsQueue(SC.i.QueueName, q.AOQDATA)
   		      	say 'Page request routed to' SC.i.Name':' Number Message
   		      	Number = ''
   		      	leave i
   		      	end
   		      end
   			end
   		If Number \= '' then do
         	Data.0 = 1
         	Data.1 = '+++ Unable to route Page request:' Number Message
         	say Data.1
				if q.AOQQNAME \= '' then do
      			SRVQueue~QueueAOMrsQueue(q.AOQQNAME, 8,, Data.)
      			end
		   	end
   		q. = SRVQueue~PullAOMrsQueue(0)
		   end
		end
		

	Do i = 1 to SC.0
		Msgs = SC.i.Queue~queued
		if Msgs > 0 then do
			if SC.i.Limit = 0 then msgLimit = 999999
			                  else msgLimit = SC.i.Limit
  			say Msgs "Message(s) queued on" SC.i.Queue~Name "for processing"
			if SC.i.Method~connect(SC.i.COMport, SC.i.COMinit, SC.i.COMmode) = 'CONNECT' then do
	  			if SC.i.Method~logon = 0 then do min(msgLimit, Msgs)
				   q. = SC.i.Queue~PullAOMrsQueue(0)
					if q.AOQRC = 0 then do
						parse var q.AOQLINE.1 Number Message
						Number = Number~changestr('+43','0')
						parse value SC.i.Method~SendMessage(Number, Message) with RC Retry Msg
  	            	Data.0 = 1
  	            	Data.1 = Msg
      				if q.AOQQNAME \= '' then do
   	      			SC.i.Queue~QueueAOMrsQueue(q.AOQQNAME, RC,, Data.)
   	      			end
   	      		say "Page request issued to" Number "has completed with RC="RC
						if \Retry then leave
						end
					else do
						-- pull from queue failed
						say "PullAOMrsQueue failed with RC="RC
						do q over q.
							say q '=' q.q
							end
						end
					end
				else do
					-- logon has failed
	 	 			say "Logon to Service Center" SC.i.Queue~Name "has failed"
					end
				SC.i.Method~disconnect
				end
			else do
				say "Connect to" SC.i.COMport "has failed ...."
--				call SysSleep 20
				end
			end
		end
	end

Return    

Syntax:
	say 'Terminated by user interrupt'
	Condition.Type        = condition("c")                               
	Condition.Description = condition("d")                               
	Condition.State       = condition("s")                               
	Condition.Location    = SIGL                                         
	Condition.Source      = strip(sourceline(SIGL),"t")                  
                                                                     
	say 'Invocation Mode' Mode                         
	say 'Exception type' Condition.Type                
	say 'Exception state' Condition.State              
	say 'Source line #' Condition.Location             
	say 'Source' Condition.Source                      
	
	Return


MSG001:	say 'Initialization of WindowsRegistry Class failed'
			exit
	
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


::REQUIRES 'TAP.CLS'        /* Load the Telocator Alphanumeric Protocol Class */   
::REQUIRES 'AOMRS.CLS'
