/*


		GSM.CLS 

		Object REXX Class Definition for GSM 
		Version 1.00	
		
		Supports Text and PDU Mode.


		Supports 
				AT Commands originating from GSM 07.07
					AT+CACM Accumulated call meter (ACM) reset or query
					AT+CALA Set alarm time
					AT+CAMM Accumulated call meter maximum (ACMmax) set or query
					AT+CAOC Advice of Charge information
					AT+CBST Select bearer service type
					AT+CCFC Call forwarding number and conditions control
					AT+CCLK Real Time Clock
					AT+CCUG: Closed User Group
					AT+CCWA Call waiting
					AT+CEER Extended error report
					AT+CFUN Set phone functionality
					AT+CGMI Request manufacturer identification
					AT+CGMM Request model identification
					AT+CGMR Request revision identification of software status
					AT+CGSN Request product serial number identification (IMEI) identical to GSN
					AT+CHLD Call hold and multiparty
					AT+CHUP Hang up call
					AT+CIMI Request international mobile subscriber identity
					AT+CIND Indicator control
					AT+CLCC List current calls of ME
					AT+CLCK Facility lock
					AT+CLIP Calling line identification presentation
					AT+CLIR Calling line identification restriction
					AT+CLVL Loudspeaker volume level
					AT+CMEE Report mobile equipment error
					AT+CMER Mobile equipment event reporting
					AT+CMUT Mute control
					AT+CMUX Enter multiplex mode
					AT+COPN Read operator names
					AT+COPS Operator selection
					AT+CPAS Mobile equipment activity status
					AT+CPBR Read current phone book entries
					AT+CPBS Select phone book memory storage
					AT+CPBW Write phone book entry
					AT+CPIN Enter PIN
					AT+CPIN2  Enter PIN2
					AT+CPUC  Price per unit and currency table
					AT+CPWD Change password
					AT+CR Service reporting control
					AT+CRC Set Cellular Result Codes for incoming call indication
					AT+CREG Network registration
					AT+CRLP Select radio link protocol param. for orig. non-transparent data call
					AT+CRSM Restricted SIM access
					AT+CSCS Set TE character set
					AT+CSNS Single Numbering Scheme
					AT+CSQ Signal quality
					AT+CSSN Supplementary service notifications
					AT+CUSD Unstructured supplementary service data
					AT+VTD=<n> Tone duration
					AT+VTS DTMF and tone generation (<Tone> in {0-9, *, #, A, B, C, D})
					AT+WS46 Select wireless network 

				AT commands originating from GSM 07.05 for SMS
					AT+CMGC Send an SMS command
					AT+CMGD Delete SMS message
					AT+CMGF Select SMS message format
					AT+CMGL List SMS messages from preferred store
					AT+CMGR Read SMS message
					AT+CMGS Send SMS message
					AT+CMGW Write SMS message to memory
					AT+CMSS Send SMS message from storage
					AT+CNMA New SMS message acknowledge to ME/TE, only phase 2+
					AT+CNMI New SMS message indications
					AT+CPMS Preferred SMS message storage
					AT+CSCA SMS service centre address
					AT+CSCB Select cell broadcast messages
					AT+CSDH Show SMS text mode parameters
					AT+CSMP Set SMS text mode parameters
					AT+CSMS Select Message Service
	
		(c)  Copyright Christian Kulovits 2004. All Rights Reserved.
	
*/


.LOCAL["7Bit-Alphabet"] = "@£$¥èéùìðÇ"'0a'x"Øø"'0d'x"Åå" || ,
								  " _          ÆæßÉ" || ,
								  " !""#¤%&'()*+,-./" ||,
								  "0123456789:;<=>?" ||,
								  "¡ABCDEFGHIJKLMNO" ||,
								  "PQRSTUVWXYZÄÖÑÜ§" ||,
								  "¿abcdefghijklmno" ||,
								  "pqrstuvwxyzäöñüà"


if RxFuncQuery('RxCommLoadFuncs') then do
	call RxFuncAdd 'RxCommLoadFuncs', 'RXCOMM', 'RxCommLoadFuncs'
	call RxCommLoadFuncs
	end

::REQUIRES "AOMRS.CLS"


::CLASS GSM PUBLIC

::METHOD DefaultName ATTRIBUTE
::METHOD PortName ATTRIBUTE
::METHOD InitString ATTRIBUTE
::METHOD PortHandle ATTRIBUTE
::METHOD Command ATTRIBUTE
::METHOD Status ATTRIBUTE
::METHOD Response ATTRIBUTE
::METHOD MEM1 ATTRIBUTE
::METHOD MEM2 ATTRIBUTE
::METHOD MEM3 ATTRIBUTE
::METHOD MessageFormat ATTRIBUTE


::METHOD init

	expose GLB. CR LF CRLF SUB ESC

	self~DefaultName = 'The GSM class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	self~PortName = "COM1"
	self~InitString = ""
	self~PortHandle = 0
	self~MEM1 = .NIL
	self~MEM2 = .NIL
	self~MEM3 = .NIL

	self~MessageFormat = "PDU" -- set default Message Format to PDU Mode
		
	parse source Src
	
	GLB.LockSerialPort = .FALSE
	self~PortHandle = -1
	GLB.Terminate = .FALSE

	GLB.SyncronRequestInProgress = .FALSE
	
	GLB.!ESC = "CR LF CRLF SUB ESC"
	
   GLB.Queue = RxQueue('Create', 'RXQGSM')
	GLB.!INDCTL.0 = 0

	
	CR = '0D'x
	LF = '0A'x
	CRLF = CR || LF
	SUB = '1A'x
	ESC = '1B'x

	RC = RxCommInit(,,'1')


::METHOD uninit

	expose GLB.
	RC = trace(GLB.TraceOpt)

	if self~PortHandle > 0 then self~Terminate
	return



::METHOD Terminate

	expose GLB.
	RC = trace(GLB.TraceOpt)

	GLB.Terminate = .TRUE
	self~Close

	return RC


::METHOD SetTraceOpt

	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg GLB.TraceOpt
	

::METHOD SetPortName

	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg PortName
	
	if arg() > 1 then raise syntax 93.902 array ( 1 )
	if arg(1,'Omitted') then raise syntax 93.903 array ( 'Port Name' )
	
	self~PortName = PortName


::METHOD Open

	expose GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	use arg ComPort

	self~PortHandle = RxCommOpen( COMport )

	if self~PortHandle > 0 then RC = 1
								  else RC = 0
	return RC

	
::METHOD Setup

	expose GLB. (GLB.!ESC)

	RC = trace(GLB.TraceOpt)
trace 'I'
	use arg  ModemInitString, ComMode

	if arg(1, 'Omitted') then ModemInitString = ''

	Mode = 'parity=n data=8 stop=1 xon=off baud=19200 odsr=off octs=on dtr=off idsr=off rts=on'
	if arg(2, 'Omitted') then ComMode = Mode
								else if ComMode = '' then ComMode = Mode

	if self~PortHandle > 0 then do
		RC = RxCommSetup(self~PortHandle, 4096, 4096)
		RC = RxCommSetState( self~PortHandle, ComMode)
		RC = RxCommSetTimeouts(self~PortHandle, 500, 100, 100, 10, 1)

  		do gms = 1 to 3
     		RC = RxCommGetModemStatus(self~PortHandle)
      	if RC = 0 then do
      		if MS_CTS_ON = 1 then do
      			-- init modem
   				do i = 1 to 3
   					RC = RxCommWrite(self~PortHandle, 0, "AT"CR)
        				OK = RxCommRead(self~PortHandle, 50)
        				if OK~pos(CRLF"OK"CRLF) > 0 then do
        					RC = 1
         				if ModemInitString \= '' then do
         					RC = RxCommWrite(self~PortHandle, 0, ModemInitString || CR)
               			OK = RxCommRead(self~PortHandle, 250 )
               			if OK~pos(CRLF"OK"CRLF) > 0 then do
               				RC = 1
               				leave gms
               				end
               			end
        					end
   					if i < 3 then call SleepMS(200)
        				RC = 0
        				end -- do i = 1 to 3
        			end -- if MS_CTS_ON = 1
        		end
			if gms < 3 then call SleepMS(500)
        	end -- do 3
		end
	else RC = 0

	return RC

	
ModemError:
	call RxCommClose self~PortHandle
	Return 'ERROR'
	


::METHOD Close

	expose GLB.
	RC = trace(GLB.TraceOpt)

	if self~PortHandle > 0 then do
		call RxCommClose self~PortHandle
		self~PortHandle = 0
		end

	Return 0


::METHOD Write

	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg String

	if self~PortHandle > 0 then do
		call DumpData "Write:    ", String
		RC = RxCommWrite( self~PortHandle, 0, String)
		end

	return RC	


--::METHOD WaitEvent UNGUARDED
--
--	expose GLB.
--	RC = trace(GLB.TraceOpt)
--	
--	use arg EventMask
--	
--	if self~PortHandle > 0 then do
--		Events = RxCommWaitEvent(self~PortHandle, EventMask)
--		end
--	else Events = ''
--
--	return Events
--		
--
::METHOD Read

	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg Delay

	RB.URC.0 = 0
	RB.Data = ''
	RB.SyncData = ''

	RC = RxCommSetTimeouts( self~PortHandle, 500, 50, 1, 10, 1)

	do until RB.SyncData~length > 0
		rxInput = RxCommRead( self~PortHandle,, 256 )  -- ReadSync
		RB.Input = rxInput
		drop rxInput
		if RB.Input~length = 0 then leave -- Timeout has occured !!
		call DumpData "Read:     ", RB.Input
		RB. = self~ScanBuffer(RB.)
		x = RB.Data
		x = RB.SyncData
		end

	return RB.SyncData


::METHOD ReadURC

	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg Delay
	RB.URC.0 = 0
	RB.Data = ''
	RB.SyncData = ''

	RC = RxCommSetTimeouts( self~PortHandle, 500, 50, 1, 10, 1)

	rxInput = RxCommRead( self~PortHandle,, 256 )  -- ReadURC
	RB.Input = rxInput
	drop rxInput
	if RB.Input~length > 0 then do
		call DumpData "ReadURC:  ", RB.Input
		RB. = self~ScanBuffer(RB.)
		end

	return RB.


::METHOD ScanBuffer UNGUARDED
	
	expose  GLB. (GLB.!ESC)

	OK = CRLF || "OK" || CRLF
	ERROR = CRLF || "ERROR" || CRLF
	CMSERROR = CRLF || "+CMS ERROR:"
	PROMPT = CRLF || "> "

	CCCM  = CRLF || "+CCCM:"
	CREG  = CRLF || "+CREG:"
	CRING = CRLF || "+CRING:"
	CLIP  = CRLF || "+CLIP:"
	CMTI  = CRLF || "+CMTI:"
	CMT   = CRLF || "+CMT:"
	CBM   = CRLF || "+CBM:"
	CDS   = CRLF || "+CDS:"
	CDSI  = CRLF || "+CDSI:"
	CSSI  = CRLF || "+CSSI:"
	CSSU  = CRLF || "+CSSU:"
	SMGO  = CRLF || "^SMGO:"
	SCKS  = CRLF || "^SCKS:"
	SBC   = CRLF || "^SBC:"
	START =         "^SYSSTART"
	CALA  = CRLF || "+CALA:"
	CIEV  = CRLF || "+CIEV:"
	CCWA  = CRLF || "+CCWA:"
	SCWA  = CRLF || "^SCWA:"
	CUSD  = CRLF || "+CUSD:"
	SSIM  = CRLF || "^SSIM READY"


	RC = trace(GLB.TraceOpt)

	use arg RB.

	RB.SyncData = ''

	s = RB.Data~length + 1
	RB.Data = RB.Data || RB.Input
	x = RB.Data~substr(s)~pos(CRLF)
	if x > 0 then x = x + s-1 
	do while x > 0
		s = x
		select
			when RB.Data~substr(x, OK~length) = OK,
				| RB.Data~substr(x, ERROR~length) = ERROR,
				| RB.Data~substr(x, CMSERROR~length) = CMSERROR then do
				l = RB.Data~substr(x+2)~pos(CRLF)
				if l = 0 then leave -- RB.Data is incomplete
				RB.SyncData = RB.Data~substr(1, x+2 + l)
				RB.Data = RB.Data~delstr(1, x+2 + l)
say "RB.SyncData="RB.SyncData
say "    RB.Data="RB.Data

				s = -1
				end
				
			when RB.Data~substr(x, PROMPT~length) = PROMPT then do
				RB.SyncData = RB.Data~substr(1, x+3)
				RB.Data = RB.Data~delstr(1, x+3)
say "RB.SyncData="RB.SyncData
say "    RB.Data="RB.Data
				s = -1
				end
				
--			Text Mode
--				+CMT: <oa>,,<scts>[,<tooa>,<fo>,<pid>,<dcs>,<sca>,<tosca>,<length>]<CR><LF><rb.data>
--				+CBM: <sn>,<mid>,<dcs>,<page>,<pages><CR><LF><rb.data>
--			PDU Mode
--				+CMT: ,<length><CR><LF><pdu>
--				+CBM: <length><CR><LF><pdu>
			when RB.Data~substr(x, CBM~length) = CBM,
			   | RB.Data~substr(x, CMT~length) = CMT then do

				if RB.Data~substr(x, CMT~length) = CMT then CNMA. = self~CNMA
				
				if self~MessageFormat = "TEXT" then do
					-- Text Mode
   				l1 = RB.Data~substr(x+2)~pos(CRLF)
   				if l1 = 0 then leave -- RB.Data is incomplete
   				l2 = RB.Data~substr(x+2+l1+1)~pos(CRLF)
   				if l2 = 0 then leave -- RB.Data is incomplete
   				l2 = l1 + l2
   				Message = RB.Data~substr(x+2, l2)
   				RB.Data = RB.Data~delstr(x, 2+l2+2)
   				end
   			else do
   				-- PDU Mode
					if RB.Data~substr(x+2)~countstr(CRLF) >= 2 then do
   					-- complete string
 		  				l1 = RB.Data~substr(x+2)~pos(CRLF)
   					l2 = RB.Data~substr(x+2+l1+1)~pos(CRLF)
	   				Message = RB.Data~substr(x+2, l1+l2)
   					RB.Data = RB.Data~delstr(x, l1+l2+4)
   					end
   				else do
   					-- incomplete string
   					signal syntax
   					end
   				end
   			
				call DumpData "URC Message >", Message
				u = RB.URC.0 + 1
				RB.URC.u = Message
				RB.URC.0 = u
				if x = 1 then s = -1
							else s = x-2
				end
				
--			Text Mode
--				+CDSI: <mem>,<index>
--				+CDS: <fo>,<mr>,[<ra>],[<tora>],<scts>,<dt>,<st>
--				+CMTI: <mem>,<index>
--			PDU Mode
--				+CDS: ,<length><CR><LF><pdu>
			when RB.Data~substr(x, CDSI~length) = CDSI,
			   | RB.Data~substr(x, CDS~length) = CDS,
			   | RB.Data~substr(x, CMTI~length) = CMTI then do

				if RB.Data~substr(x, CDS~length) = CDS then CNMA. = self~CNMA

				if self~MessageFormat = "TEXT" then do
					-- Text Mode
				l = RB.Data~substr(x+2)~pos(CRLF)
				if l = 0 then leave -- RB.Data is incomplete
				Message = RB.Data~substr(x+2, l-1)
				RB.Data = RB.Data~delstr(x, 2+l+1)
   				end
   			else do
   				-- PDU Mode
					if RB.Data~substr(x+2)~countstr(CRLF) >= 2 then do
   					-- complete string
 		  				l1 = RB.Data~substr(x+2)~pos(CRLF)
   					l2 = RB.Data~substr(x+2+l1+1)~pos(CRLF)
	   				Message = RB.Data~substr(x+2, l1+l2)
   					RB.Data = RB.Data~delstr(x, l1+l2+4)
   					end
   				else do
   					-- incomplete string
   					signal syntax
   					end
   				end

				call DumpData "URC Message >", Message
				u = RB.URC.0 + 1
				RB.URC.u = Message
				RB.URC.0 = u
				if x = 1 then s = -1
							else s = x-2
				end

			when RB.Data~substr(x, CCCM~length) = CCCM,
				| RB.Data~substr(x, CREG~length) = CREG,
				| RB.Data~substr(x, CRING~length) = CRING,
				| RB.Data~substr(x, CLIP~length) = CLIP,
				| RB.Data~substr(x, CBM~length) = CBM,
				| RB.Data~substr(x, CSSI~length) = CSSI,
				| RB.Data~substr(x, CSSU~length) = CSSU,
				| RB.Data~substr(x, SMGO~length) = SMGO,
				| RB.Data~substr(x, SCKS~length) = SCKS,
				| RB.Data~substr(x, SBC~length) = SBC,
				| RB.Data~substr(x, START~length) = START,
				| RB.Data~substr(x, CALA~length) = CALA,
				| RB.Data~substr(x, CIEV~length) = CIEV,
				| RB.Data~substr(x, CCWA~length) = CCWA,
				| RB.Data~substr(x, CALA~length) = CALA,
				| RB.Data~substr(x, CUSD~length) = CUSD,
				| RB.Data~substr(x, SSIM~length) = SSIM then do
					
				l = RB.Data~substr(x+2)~pos(CRLF)
				if l = 0 then leave -- RB.Data is incomplete
				Message = RB.Data~substr(x+2, l-1)
				RB.Data = RB.Data~delstr(x, 2+l+1)

				call DumpData "URC Message >", Message
				u = RB.URC.0 + 1
				RB.URC.u = Message
				RB.URC.0 = u
				if x = 1 then s = -1
							else s = x-2
			   end

			otherwise
			end
		x = RB.Data~substr(s+2)~pos(CRLF)
		if x > 0 then x = x + s+1 
		end
		
	return RB.


::METHOD CNMA PROTECTED UNGUARDED
	expose GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	RC = RxCommWrite( self~PortHandle,, "AT+CNMA"CRLF)

	CNMA.URC.0 = 0
	CNMA.Data = ''
	CNMA.SyncData = ''

	rxInput = RxCommRead( self~PortHandle,, 512 )  -- Read after +CNMA
	CNMA.Input = rxInput
	drop rxInput
	if CNMA.Input~length > 0 then do
		call DumpData "Read+CNMA:", CNMA.Input
		CNMA. = self~ScanBuffer(CNMA.)
		end
	else do
		-- Timeout has occured !!
		end
	return CNMA.


::METHOD AT

	expose GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	use arg String, Delay, Options

	if arg() < 1 then raise syntax 93.901 array ( '1-3' )
	if arg() > 3 then raise syntax 93.902 array ( '1-3' )
	if arg(1,'Omitted') then raise syntax 93.903 array ( 'AT Command String' )

	if arg(2,'Exists') then do
		i = Delay~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Delay', Delay~substr(i,1))
		end
	else Delay = 500

	optLock = .TRUE
	optUnlock = .TRUE
	if arg(3,'Exists') then do
		if Options~wordpos("ASYNC") > 0 | Options~wordpos("NOLOCK") > 0 then do
			optLock = .FALSE
			optUnlock = .FALSE
			end
		if Options~wordpos("SYNC") > 0 |	Options~wordpos("LOCK") > 0 then do
			optLock = .TRUE
			optUnlock = .TRUE
			end
		if Options~wordpos("KEEP") > 0 	then optUnlock = .FALSE
		if Options~wordpos("UNLOCK") > 0 then optUnlock = .TRUE
		end

	String~strip('L')
	if String~left(2)~translate \= 'AT' then String = 'AT'String
	self~Command = String

	if self~PortHandle > 0 then do
--		if optLock then self~StartSyncronRequest
		
		RC = self~Write(String || CR)
		Input = self~Read( Delay )

		z = Input~lastpos(CRLF)
		if z > 0 then do
   		if Input~substr(z,4) = CRLF || "> " then do
   			self~Status = Input~substr(z+2,2)
   			self~Response = Input~left(z-1)
   			end
   		else do
   			y = Input~left(z)~lastpos(CRLF)
   			self~Status = Input~substr(y+2, z - y-2)
   			self~Response = Input~left(y-1)
   		   end
		   end
		else do
			-- no CRLF found in string, incomplete read ...
			self~Status = "INCOMPLETE"
			self~Response = Input
			end

  		Status. = self~Status
  		Status.!RESULT = self~Response
		end

	return Status.


::METHOD GetErrorInformation

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	ErrorInfo. = "ErrorInfo"
	ErrorInfo.Command = self~Command
	ErrorInfo.Status = self~Status
	ErrorInfo.Response = self~Response
	
	return ErrorInfo.
	
	
::METHOD ___Standard_V_25ter_AT_Commands

::METHOD EnableCommandEcho

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg EchoMode

	if arg() > 1 then raise syntax 93.902 array ( '0-1' )
	if arg(1,'Exits') then do
		if EchoMode \= 0 & EchoMode \= 1 then raise syntax 93.914 array ('EchoMode', '0, 1', EchoMode)
		end
	else EchoMode = 1

	AT. = self~AT("ATE"EchoMode)
	if AT. = "OK" then do
		GLB.CmdEcho = EchoMode
		RC = 1
		end
	else RC = 0

	return RC


::METHOD ___AT_commands_originating_from_GSM_07_07

::METHOD GetIndicatorControls

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)
trace 'I'
	if GLB.!INDCTL.0 = 0 then do
   	AT. = self~AT("+CIND=?")
   	if AT. = "OK" then do
   --		+CIND: ((battchg,(0-5)),(signal,(0-7,99)),(service,(0-1)),(sounder,(0-1)),(message,(0-1)),(call,(0-1)),(roam,(0-1)),(smsfull,(0-1)),(rssi,(0-5,99)))
   		parse var AT.!RESULT "+CIND:" IndicatorList (CRLF) .
   		IndicatorList = IndicatorList~changestr("),(", ") (")~strip
			if IndicatorList~left(2) = '((' then IndicatorList = IndicatorList~substr(2, IndicatorList~length-2)
   		
   --		(battchg,(0-5)) (signal,(0-7,99)) (service,(0-1)) (sounder,(0-1)) (message,(0-1)) (call,(0-1)) (roam,(0-1)) (smsfull,(0-1)) (rssi,(0-5,99))
   		GLB.!INDCTL.0 = 0
   		do until IndicatorList~length = 0
   			parse var IndicatorList Indicator IndicatorList
   			parse var Indicator '(' indDescr ',(' indValues '))'
   			i = GLB.!INDCTL.0 + 1
   			GLB.!INDCTL.0 = i
   			GLB.!INDCTL.i.!NAME = indDescr
   			GLB.!INDCTL.i.!VALUES = indValues
   			end
   		end
   	end

  	AT. = self~AT("+CIND?")
  	CIND. = AT.
  	if AT. = "OK" then do
--		+CIND: 5,99,1,0,0,0,0,0,3
  		parse var AT.!RESULT "+CIND:" Values (CRLF) .
  		Values = Values~strip
  		do i = 1 to GLB.!INDCTL.0 until Values~length = 0
  			parse var Values indValue ',' Values
  			GLB.!INDCTL.i.!VALUE = indValue
  			void = value("CIND.!"GLB.!INDCTL.i.!NAME, indValue)
  			end
  		end

	return CIND.
	

::METHOD RealTimeClock


::METHOD QueryPIN

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CPIN?")

	if AT. = "OK" then do
		parse var AT.!RESULT . "+CPIN: " RC (CRLF) .
		end
	else RC = "ERROR"

	return RC


::METHOD EnterPIN

	expose  GLB.
	RC = trace(GLB.TraceOpt)
trace 'I'
	use arg PIN, NewPIN

	if arg() < 1 then raise syntax 93.901 array ( '1-2' )
	if arg() > 2 then raise syntax 93.902 array ( '1-2' )
	
	if arg(1,'Exists') then do
		i = PIN~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('PIN', PIN~substr(i,1))
		PIN = '"'PIN'"'
		end
	else raise syntax 93.903 array ( 'PIN' )

	if arg(2,'Exists') then do
		i = NewPIN~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('new PIN', PIN~substr(i,1))
		NewPIN = ',"'NewPIN'"'
		end
	NewPIN = ""

	AT. = self~AT("+CPIN="PIN||NewPIN)
	if AT. = "OK" then RC = 1
					  else RC = 0
	return RC


::METHOD EnterPIN2


::METHOD ChangePassword


	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg Facility, OldPwd, NewPwd
	
	if arg() > 3 then raise syntax 93.902 array ( 3 )
	if arg(1,'Exists') then do
--		AT. = self~AT("+CPWD=?")
--			+CPWD: ("PS",4),("PF",8),("SC",8),("AO",4),("OI",4),("OX",4),("AI",4),("IR",4),
--					 ("AB",4),("AG",4),("AC",4),("PN",8),("PU",8),("PP",8),("PC",8),("P2",8)
-- 		OK
--		if AT. = "OK" then do
--			parse var AT.!RESULT "+CPWD:" FacilityList (CRLF) .
--			FacilityList = FacilityList~translate('    ','(",)')~space
--			Facility.0 = 0
--			do until List~length = 0
--				parse var FacilityList . '("' fac '",' pwdlenght ')' FacilityList
--				f = Facility.0 + 1
--				Facility.f.Name = fac
--				Facility.f.
--			end
		Facility = '"'Facility'"'
		end
	else raise syntax 93.903 array ( 'Facility' )

	if arg(2,'Exists') then do
		-- TODO check for correct length
		OldPwd = '"'OldPwd'"'
		end
	else OldPwd = ''

	if arg(3,'Exists') then do
		-- TODO check for correct length
		NewPwd = '"'NewPwd'"'
		end
	else raise syntax 93.903 array ( 'New Password' )
	
	AT. = self~AT("+CPWD="Facility","OldPwd","NewPwd)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC


::METHOD GetOperatorSelection

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+COPS?")
	COPS. = AT.
	if AT. = "OK" then do
--		??+COPS: 0,0,"one"????OK????
		parse var Msgs "+COPS:" COPS.!MODE ',' COPS.!FORMAT ',' COPS.!OPER (CRLF) .
		end
		
	return COPS.	


::METHOD ___AT_commands_originating_from_GSM_07_05_for_SMS
::METHOD ______GeneralConfigurationCommands

::METHOD SetMessageService

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg argService

	if arg() > 1 then raise syntax 93.902 array ( 1 )
	if arg(1,'Omitted') then raise syntax 93.903 array ( 'Messaging Service' )
	i = argService~verify('0123456789')
	if i > 0 then raise syntax 93.904 array ('Messaging Service', argService~substr(i,1))

	AT. = self~AT("+CSMS="argService)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC


::METHOD GetMessageService

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	Service = ""
	
	AT. = self~AT("+CSMS=?")
	if AT. = "OK" then do
		parse var AT.!RESULT "CSMS:" . '(' Services ')' .
		Services = Services~translate(' ', ',')~space
		end
	else Services = -1

	return Services



::METHOD SetPreferredMessageStorage

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg mem1, mem2, mem3

-- mem1	Memory to be used when listing, reading and deleting messages
--	mem2	Memory to be used when writing and sending messages
--	mem3	Received messages will be placed to this storage if routing to TE is not set

	if arg() < 1 then raise syntax 93.901 array ( '1-3' )
	if arg() > 3 then raise syntax 93.902 array ( '1-3' )

	mem. = self~GetPreferredMessageStorage

	if arg(1,'Exists') then do
		mem1 = mem1~translate
		if mem.1.!VALID~wordpos(mem1) = 0 then raise syntax 93.914 array ( 'Memory 1', mem.1.!VALID, mem1 )
		mem1 = '"'mem1'"'
		end
	else mem1 = ""

	if arg(2,'Exists') then do
		mem2 = mem2~translate
		if mem.2.!VALID~wordpos(mem2) = 0 then raise syntax 93.914 array ( 'Memory 2', mem.2.!VALID, mem2 )
		mem2 = ',"'mem2'"'
		end
	else mem2 = ","

	if arg(3,'Exists') then do
		mem3 = mem3~translate
		if mem.3.!VALID~wordpos(mem3) = 0 then raise syntax 93.914 array ( 'Memory 3', mem.3.!VALID, mem3 )
		mem3 = ',"'mem3'"'
		end
	else mem3 = ""

--TODO check if preferred storage is already set to the same type as requested

	if mem2 = "," & mem3 = "" then mem2 = ""
	
	AT. = self~AT("+CPMS="mem1 || mem2 || mem3)
	if AT. = "OK" then mem. = 1
					  else mem. = 0
	parse var AT.!RESULT "+CPMS: " mem.1.!USED ',' mem.1.!TOTAL ',' ,
											 mem.2.!USED ',' mem.2.!TOTAL ',' ,
											 mem.3.!USED ',' mem.3.!TOTAL (CRLF) .
	
	return mem.



::METHOD GetPreferredMessageStorage

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CPMS?")
	if AT. = "OK" then do
		mem. = 1
		parse var AT.!RESULT "+CPMS:" . '"' mem.1.!PREFERRED '",' mem.1.!USED ',' mem.1.!TOTAL ',' ,
												  '"' mem.2.!PREFERRED '",' mem.2.!USED ',' mem.2.!TOTAL ',' ,
												  '"' mem.3.!PREFERRED '",' mem.3.!USED ',' mem.3.!TOTAL (CRLF) .
		end

	if self~MEM1 = .NIL then do
   	AT. = self~AT("+CPMS=?")
   	if AT. = "OK" then do
   		parse var AT.!RESULT "+CPMS:" "(" mem.1.!VALID ")" . "(" mem.2.!VALID ")" . "(" mem.3.!VALID ")" .
   		mem.1.!VALID = mem.1.!VALID~translate('', '"')~translate(' ',',')~space
   		mem.2.!VALID = mem.2.!VALID~translate('', '"')~translate(' ',',')~space
   		mem.3.!VALID = mem.3.!VALID~translate('', '"')~translate(' ',',')~space
   		end
   	else do
			mem. = 0
   		mem.1.!VALID = "SM ME MT"
   		mem.2.!VALID = "SM ME MT"
   		mem.3.!VALID = "SM MT"
   		end
   	
   	self~MEM1 = mem.1.!VALID
   	self~MEM2 = mem.1.!VALID
   	self~MEM3 = mem.1.!VALID
   	end
   else do
   	mem.1.!VALID = self~MEM1
   	mem.2.!VALID = self~MEM2
   	mem.3.!VALID = self~MEM3
   	end

	return mem.



::METHOD SetMessageFormat

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg argMode

	Mode = ""
	
	if arg() > 1 then raise syntax 93.902 array ( '0-1' )
	if arg(1,'Omitted') then argMode = "PDU"

	select 
		when "PDU"~abbrev(argMode) then Mode = 0
		when "TEXT"~abbrev(argMode) then Mode = 1
		otherwise
		raise syntax 93.914 array ( 'Mode', 'PDU, TEXT', argMode )
		end

--	self~AT("+CMGF=?")
--	parse var RESULT '+CMGF:' '(' SupportedModes ')' .
--	if SupportedModes~pos(Mode) = 0
	
	AT. = self~AT("+CMGF="Mode)
	if AT. = "OK" then do
		RC = 1
		self~MessageFormat = argMode
		end
	else RC = 0
	
	return RC


::METHOD GetMessageFormat

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CMGF?")
	if AT. = "OK" then do
		parse var AT.!RESULT "+CMGF:" Mode "OK"
		select 
			when Mode = 0 then Mode = "PDU"
			when Mode = 1 then Mode = "TEXT"
			otherwise
			end
		self~MessageFormat = Mode
		end
	else Mode = -1

	return Mode



::METHOD ___MessageConfigurationCommands
::METHOD ______SetServiceCentreAddress


::METHOD GetServiceCentreAddress

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CSCA?")
	if AT. = "OK" then do
		parse var AT.!RESULT "+CSCA:" sca ',' tosca "OK"
		RC = sca~space(0) tosca~space(0)
		end
	else RC = -1

	return RC


::METHOD SetTextModeParameters

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg fo, vp, pid, dcs

	if arg() > 4 then raise syntax 93.902 array ( '0-4' )
	if arg(1,'Exists') then do
		i = fo~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('fo', fo~substr(i,1))
		end
	if arg(2,'Exists') then do
		i = vp~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('vp', fo~substr(i,1))
		end
	if arg(3,'Exists') then do
		i = pid~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('pid', fo~substr(i,1))
		end
	if arg(4,'Exists') then do
		i = dcs~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('dcs', fo~substr(i,1))
		end

	AT. = self~AT("+CSMP="fo','vp','pid','dcs)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC


::METHOD GetTextModeParameters

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CSMP?")
	if AT. = "OK" then do
		parse var AT.!RESULT "+CSMP:" fo ',' vp ',' pid ',' dcs  . "OK"
		RC = fo~space(0) vp~space(0) pid~space(0) dcs~space(0)
		end
	else RC = -1

	return RC


::METHOD ______SetCellBroadcastMessageTypes
::METHOD ______GetCellBroadcastMessageTypes
::METHOD ______SaveSettings
::METHOD ______RestoreSettings

::METHOD ___MessageReceivingAndReadingCommand

::METHOD SetNewMessageIndications

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg mode, mt, bm, ds, bfr

	if arg() > 5 then raise syntax 93.902 array ( '0-5' )
	if arg(1, 'Exist') then do
		i = mode~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Mode', mode~substr(i,1))
		if mode < 0 | mode > 3 then raise syntax 93.914 array ( 'Mode', '0, 1, 2, 3', mode )
		end
	else mode = 0

	if arg(2, 'Exist') then do
		i = mt~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('mt', mt~substr(i,1))
		if mt < 0 | mt > 3 then raise syntax 93.914 array ( 'mt', '0, 1, 2, 3', mt )
		end
	else mt = 0

	if arg(3, 'Exist') then do
		i = bm~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('bm', bm~substr(i,1))
		if bm < 0 | bm > 3 | bm = 1 then raise syntax 93.914 array ( 'bm', '0, 2, 3', bm )
		end
	else bm = 0

	if arg(4, 'Exist') then do
		i = bfr~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('bfr', bfr~substr(i,1))
		if bfr \= 1 then raise syntax 93.914 array ( 'bfr', '1', bfr )
		end
	else bfr = 0

	AT. = self~AT("+CNMI="mode','mt','bm','ds','bfr)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC


::METHOD GetNewMessageIndications

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	AT. = self~AT("+CNM?I")
	if AT. = "OK" then do
		parse var AT.!RESULT "+CNMI:" mode ',' mt ',' bm ',' ds ',' bfr . "OK"
		RC = mode~space(0) mt~space(0) bm~space(0) ds~space(0) bfr~space(0)
		end
	else RC = -1

	return RC


::METHOD AcknowledgeNewMessage UNGUARDED

	expose  GLB.
	RC = trace(GLB.TraceOpt)

	use arg LockOption            -- AcknowledgeNewMessage

	if arg() > 1 then raise syntax 93.902 array ( '1' )
	if arg(1,'Omitted') then LockOption = ""
	
	AT. = self~AT("+CNMA",,LockOption)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC



::METHOD ListMessages

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	use arg stat, mem

	if arg() > 2 then raise syntax 93.902 array ( '0-2' )
	if arg(1,'Omitted') then stat = "REC UNREAD"

	select 
		when stat = "REC UNREAD" then nop
		when stat = "REC READ" then nop
		when stat = "STO UNSENT" then nop
		when stat = "STO SENT" then nop
		when stat = "ALL" then nop
		otherwise
		raise syntax 93.914 array ( 'Message Status', '"REC UNREAD", "REC READ", "STO UNSENT", "STO SENT", "ALL"', stat )
		end

	MSG.0 = 0

	AT. = self~AT('+CMGL="'stat'"')
	if AT. = "OK" then do
		Msgs = AT.!RESULT
		if Msgs~pos("+CMGL:") > 0 then do until Msgs~length = 0
  			MSG.0 = MSG.0 + 1
  			m = MSG.0
 			parse var Msgs "+CMGL:" index ',' stat ',' fo ',' .
			if fo~datatype('N') then do
				parse var Msgs "+CMGL:" sss (CRLF) Msgs
    			MSG.m.!INDEX = GetString(sss, 1)
     			MSG.m.!STAT = GetString(sss, 2)
     			MSG.m.!FO = fo
     			MSG.m.!MR = GetString(sss, 4)
     			MSG.m.!RA = GetString(sss, 5)
     			MSG.m.!TORA = GetString(sss, 6)
     			MSG.m.!SCTS = GetString(sss, 7)
     			MSG.m.!DT = GetString(sss, 8)
     			MSG.m.!ST = GetString(sss, 9)

     			MSG.m.!OA = ''
     			MSG.m.!ALPHA = ''
     			MSG.m.!TOOA = ''
     			MSG.m.!UDL = ''
     			MSG.m.!UD = strip(MSG.m.!FO', 'MSG.m.!MR', 'MSG.m.!DT   MSG.m.!ST)
				end
			else do
				parse var Msgs "+CMGL:" sss (CRLF) data (CRLF) Msgs
    			MSG.m.!INDEX = GetString(sss, 1)
     			MSG.m.!STAT = GetString(sss, 2)
     			MSG.m.!FO = 0
     			MSG.m.!OA = GetString(sss, 3)
     			MSG.m.!ALPHA = GetString(sss, 4)
     			MSG.m.!SCTS = GetString(sss, 5)
     			MSG.m.!TOOA = GetString(sss, 6)
     			MSG.m.!UDL = GetString(sss, 7)
     			MSG.m.!UD = data
   			end
			end
		end

	return MSG.



::METHOD ReadMessage

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	use arg index, mem

	if arg() > 2 then raise syntax 93.902 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Message Index' )
	else do
		if index~length = 0 then raise syntax 93.903 array ( 'Message Index' )
		i = index~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Message Index', index~substr(i,1))
		end
--   if arg(2,'Exists') then if self~MEM1 \= mem then do
--   	MEM. = self~SetPreferredMessageStorage(mem)
--   	if MEM. = .FALSE then raise syntax 93.904 array ('Memory', MEM.!RESULT)
--   	end
		
	MSG. = -1

	AT. = self~AT("+CMGR="index)
	if AT. = "OK" then do
  		Msgs = AT.!RESULT
  		MSG. = "OK"
  		MSG.!INDEX = 	index
   	if self~MessageFormat = "TEXT" then do
   		-- Text Mode
	  		parse var Msgs "+CMGR:" sss (CRLF) data
	  		MSG.!STAT = 	GetString(sss, 1)
   		MSG.!OA = 		GetString(sss, 2)
   		MSG.!SCTS = 	GetString(sss, 4)
   		MSG.!TOOA = 	GetString(sss, 5)
   		MSG.!FO = 		GetString(sss, 6)
   		MSG.!PID = 		GetString(sss, 7)
   		MSG.!DCS = 		GetString(sss, 8)
   		MSG.!SCA = 		GetString(sss, 9)
   		MSG.!TOSCA = 	GetString(sss, 10)
   		MSG.!UDL = GetString(sss, 11)
   		MSG.!UD = data
   		end
   	else do
   		-- PDU Mode
	  		parse var Msgs "+CMGR:" sss (CRLF) MSG.!PDUX (CRLF)
 	  		MSG.!STAT = 	GetString(sss, 1)
	  		MSG.!ALPHA = 	GetString(sss, 2)
   		MSG.!PDUL = 	GetString(sss, 3)
   		if MSG.!STAT < 2 then Mode = 'Incomming'
   							  else Mode = 'Outgoing'
   		if MSG.!PDUL > 0 then do
				PDU. = ParsePDU(MSG.!PDUX~x2c, Mode, 1)
				do Name over PDU.
					void = value("MSG.!"Name, PDU.Name)
   				end
   			end
   		else MSG. = "EMPTY RECORD"
   		drop PDU.
   		end
		end

	return MSG.





::METHOD ___MessageSendingAndWritingCommands


::METHOD SendMessage

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	SMS. = 0

	use arg da, SmsText -- SendMessage

	if arg() < 1 then raise syntax 93.901 array ( '2-n' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Destination Address' )
   else do
   	da = da~space(0)
   	if da~left(1) = "+" then o = 1
   							  else o = 0
		i = da~substr(1+o)~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Destination Address', da~substr(i+o,1))
		end

--	if arg(2,'Omitted') then raise syntax 93.903 array ( 'Message Text' )

--	AT. = self~AT('+CMGS="'da'"'|| CR || SmsText || SUB,,,,CRLF"> ")

	if self~MessageFormat = "TEXT" then do
   	SMS. = self~AT('+CMGS="'da'"',,"NOLOCK")
   	if SMS. = "> " then do
   		CMGS.!RESULT = SMS.!RESULT
   		do i = 2 to arg()
   			if arg(i, 'Exists') then do
   				SMS. = self~Write(arg(i) || CR)
   				Input = self~Read
   				CMGS.!RESULT = CMGS.!RESULT || Input
   				end
   			end
   		CMGS.!RESULT = CMGS.!RESULT || SUB
   		RC = self~Write(SUB)
   		SMS. = 1
   		Data = self~Read
   say "SendMessage: Data after SUB" Data
   		parse var Data "+CMGS: " SMS.!MR (CRLF) .
   		p = Data~pos("+CMS ERROR:")
   		if p > 0 then parse value Data~substr(p) with SMS.!ERROR (CRLF) .
   					else SMS.!ERROR = "OK"
   		SMS.!RESULT = CMGS.!RESULT || Data
   		end
   	end
   
   else do
   	-- PDU Mode
   	SC = ''
   	PDU = BuildSmsSubmit(da, SmsText)
   	lPDU = PDU~length
   	PDU = BuildAddress(SC)(PDU)
   	SMS. = self~AT('+CMGS='lPDU,,"NOLOCK")
   	if SMS. = "> " then do
   		CMGS.!RESULT = SMS.!RESULT
			SMS. = self~Write(PDU~c2x || SUB)
   		Data = self~Read
  say "SendMessage: Data after SUB" Data
   		parse var Data "+CMGS: " SMS.!MR (CRLF) .
   		p = Data~pos("+CMS ERROR:")
   		if p > 0 then parse value Data~substr(p) with SMS.!ERROR (CRLF) .
   					else SMS.!ERROR = "OK"
   		SMS.!RESULT = CMGS.!RESULT || Data
   		end
   	end

	return SMS.


::METHOD ______SendMessageFromStorage
::METHOD ______WriteMessageToMemory


::METHOD DeleteMessage

	expose  GLB. (GLB.!ESC)
	RC = trace(GLB.TraceOpt)

	use arg index, mem

	if arg() < 1 then raise syntax 93.901 array ( '1-2' )
	if arg() > 3 then raise syntax 93.901 array ( '1-2' )
   if arg(1,'Omitted') then raise syntax 93.903 array ( 'Message Index' )
   else do
   	index = index~space(0)
		i = index~verify('0123456789')
		if i > 0 then raise syntax 93.904 array ('Message Index', index~substr(i,1))
		end
   if arg(2,'Exists') then do
   	MEM. = self~SetPreferredMessageStorage(mem)
   	if MEM. = .FALSE then raise syntax 93.904 array ('Memory', MEM.!RESULT)
   	end
		

	AT. = self~AT("+CMGD="index)
	if AT. = "OK" then RC = 1
					  else RC = 0

	return RC



::METHOD ______SendCommand


::METHOD ParseMsg UNGUARDED

	expose  GLB. (GLB.!ESC)
--	RC = trace(GLB.TraceOpt)

	use arg Msg          -- ParseMsg
	
	MSG.!STRING = Msg
	MSG.!TYPE = Msg~word(1)
	
	select
		when MSG.!TYPE = "+CMT:" then do
  			MSG.!INDEX = -1
  			MSG.!STAT = "PC READ"
			if self~MessageFormat = "TEXT" then do
				--Text Mode
   			parse var Msg . sss (CRLF) data
     			MSG.!OA = GetString(sss, 1)
     			MSG.!SCTS = GetString(sss, 3)
     			MSG.!TOOA = GetString(sss, 4)
     			MSG.!FO = GetString(sss, 5)
     			MSG.!PID = GetString(sss, 6)
     			MSG.!DCS = GetString(sss, 7)
     			MSG.!SCA = GetString(sss, 8)
     			MSG.!TOSCA = GetString(sss, 9)
     			MSG.!UDL = GetString(sss, 10)
     			MSG.!UD = data
   			end
   		else do
   			-- PDU Mode
   			parse var Msg . ',' MSG.!PDUL (CRLF) MSG.!PDUX
	   		PDU. = ParsePDU(MSG.!PDUX~x2c, 'Incomming', 1)
   			do Name over PDU.
   				void = value("MSG.!"Name, PDU.Name)
   				end
   			drop PDU.
   			end
			end

		when MSG.!TYPE = "+CMTI:" then do
			parse var Msg . sss 
  			MSG.!STAT = "SMS DELIVER"
  			MSG.!MEM = GetString(sss, 1)
			MSG.!INDEX = GetString(sss, 2)
			end

		when MSG.!TYPE = "+CDS:" then do
			parse var Msg . sss (CRLF) data
			MSG.!INDEX = -1
  			MSG.!STAT = "SMS STATUS"
  			if self~MessageFormat = "TEXT" then do
  				-- Text Mode
     			MSG.!FO = GetString(sss, 1)
     			MSG.!MR = GetString(sss, 2)
     			MSG.!RA = GetString(sss, 3)
     			MSG.!TORA = GetString(sss, 4)
     			MSG.!SCTS = GetString(sss, 5)
     			MSG.!DT = GetString(sss, 6)
     			MSG.!ST = GetString(sss, 7)
     			MSG.!UD = strip(MSG.!FO', 'MSG.!MR', 'MSG.!DT   MSG.!ST)
  				end
  			else do
  				-- PDU Mode
   			parse var Msg . MSG.!PDUL (CRLF) MSG.!PDUX
	   		PDU. = ParsePDU(MSG.!PDUX~x2c, 'Incomming', 1)
   			do Name over PDU.
   				void = value("MSG.!"Name, PDU.Name)
   				end
   			drop PDU.
   			end
			end
		otherwise
		end
	
	return MSG.



::ROUTINE DumpData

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
	


::ROUTINE GetString

	use arg Strings, StringPos

	Strings = Strings~strip
	
	do i = 1 to StringPos
		c = Strings~left(1)
		select 
			when c = '"' then do
				parse var Strings '"' String '"' Strings
				if Strings~left(1) = ',' then Strings = Strings~substr(2)
				end
			when c = ',' then do
				String = ''
				Strings = Strings~substr(2)
				end
			otherwise
			parse var Strings String ',' Strings
			String = String~strip
			end
		end
		
	return String



--   SMS-DELIVER, conveying a short message from the SC to the MS
--   SMS-DELIVER-REPORT, conveying a failure cause (if necessary)
--   SMS-SUBMIT, conveying a short message from the MS to the SC.
--   SMS-SUBMIT-REPORT, conveying a failure cause (if necessary)
--   SMS-STATUS-REPORT, conveying a status report from the SC to the MS
--   SMS-COMMAND, conveying a command from the MS to the SC.



::ROUTINE BuildSmsSubmit

	use arg DestinationAddress, Text

	if arg() < 2 then raise syntax 40.3 array ('BuildSmsSubmit', '2' )
	if arg() > 2 then raise syntax 40.4 array ('BuildSmsSubmit', '2' )

	TP.FO = '00'x
	TP.FO = SetMessageTypeIndicator(TP.FO, "SUBMIT")
	TP.FO = SetRejectDuplicates(TP.FO, 'No')
	TP.FO = SetValidityPeriodFormat(TP.FO, 'NOTPRESENT')
	TP.FO = SetReplyPath(TP.FO, 'Yes')
	TP.FO = SetUserDataHeaderIndicator(TP.FO, 'No')
	TP.FO = SetStatusReportRequest(TP.FO, 'Yes')
	
	TP.MR		= BuildMessageReference(0)

	TP.DA		= BuildAddress(DestinationAddress)
	TP.PID	= BuildProtocolIdentifier("SMEtoSME")
	TP.DCS	= BuildDataCodingScheme("UNCOMPRESSED",,"DEFAULT")
	TP.VP		= BuildValidityPeriod(GetValidityPeriodFormat(TP.FO~c2x~x2d), 0)
	
	TP.UDL	= BuildUserDataLength(Text)
	TP.UD		= BuildUserData(TP.DCS, Text)
	
	ProtocolDescriptionUnit = (TP.FO)(TP.MR)(TP.DA)(TP.PID)(TP.DCS)(TP.VP)(TP.UDL)(TP.UD)

	return ProtocolDescriptionUnit


::ROUTINE BuildSmsCommand
	-- TODO
	return ProtocolDescriptionUnit


::ROUTINE ParsePDU

	use arg ProtocolDescriptionUnit, Mode, fSMSC

	if arg() < 1 then raise syntax 40.3 array ('ParsePDU', '1-3' )
	if arg() > 3 then raise syntax 40.4 array ('ParsePDU', '1-3' )

   if arg(2, 'Omitted') then Mode = "I"
   						   else Mode = Mode~strip~left(1)~translate
   
   if arg(3, 'Omitted') then fSMSC = "0"
   
   if Mode \= 'I' & Mode \= 'O' then raise syntax 40.904 array ('ParsePDU', 'Mode',"'I', 'O'", Mode)
   if fSMSC \= 0 & fSMSC \= 1 then raise syntax 40.904 array ('ParsePDU', 'SMSC',"0, 1", fSMSC)

	PDU.PDU = ProtocolDescriptionUnit
	PDU.POS = 1
	
	if fSMSC = 1 then PDU. = GetServiceCentreAddress(PDU., 'SCA')
	PDU. = GetFirstOctet(PDU.)
	Type = GetMessageTypeIndicator(PDU.FO, Mode, 'Text')
	
	select
		when Type = "DELIVER" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU.MMS 	= GetMoreMessagesToSend(PDU.FO)
			PDU.RP 	= GetReplyPath(PDU.FO)
			PDU.UDHI	= GetUserDataHeaderIndicator(PDU.FO)
			PDU.SRI	= GetStatusReportIndication(PDU.FO)
			PDU. = GetAddress(PDU., 'OA')
			PDU. = GetProtocolIdentifier(PDU.)
			PDU. = GetDataCodingScheme(PDU.)
			PDU. = GetTimeStamp(PDU., 'SCTS')
			PDU. = GetDataLength(PDU., 'UDL')
			PDU. = GetUserDataHeaderLength(PDU.)
			PDU. = GetInformationElements(PDU.)
			PDU. = GetData(PDU., 'UD')
			end

		when Type = "DELIVERREPORT" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU. = GetOctet(PDU., 'FCS')
			if PDU.FCS < 128 then do
				drop PDU.FCS
				PDU. = GetBits(PDU., 'PI')
				if '01'x~bitand(PDU.PI) then PDU. = GetOctet(PDU., 'PID')
				if '02'x~bitand(PDU.PI) then PDU. = GetOctet(PDU., 'DCS')
				if '04'x~bitand(PDU.PI) then do
					PDU. = GetDataLength(PDU., 'UDL')
					PDU. = GetUserDataHeaderLength(PDU.)
					PDU. = GetInformationElements(PDU.)
					PDU. = GetData(PDU., 'UD')
					end
				end
			end

  		when Type = "STATUSREPORT" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU.MMS 	= GetMoreMessagesToSend(PDU.FO)
			PDU. = GetMessageReference(PDU.)
			PDU. = GetAddress(PDU., 'RA')
			PDU. = GetTimeStamp(PDU., 'SCTS')
			PDU. = GetTimeStamp(PDU., 'DT')
			PDU. = GetStatus(PDU.) 
			end

  		when Type = "COMMAND" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU.SRR	= GetStatusReportRequest(PDU.FO)
			PDU. 	= GetMessageReference(PDU.)
			PDU.	= GetProtocolIdentifier(PDU.)
			PDU.	= GetCommandType(PDU.)
			PDU. 	= GetMessageNumber(PDU.)
			PDU. 	= GetAddress(PDU., 'DA')
			PDU.	= GetDataLength(PDU., 'CDL')
			PDU. 	= GetData(PDU., 'CD')
			end

  		when Type = "SUBMIT" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU.RD 	= GetRejectDuplicates(PDU.FO)
			PDU.VPF 	= GetValidityPeriodFormat(PDU.FO)
			PDU.RP 	= GetReplyPath(PDU.FO)
			PDU.UDHI	= GetUserDataHeaderIndicator(PDU.FO)
			PDU.SRR	= GetStatusReportRequest(PDU.FO)
			PDU. 	= GetMessageReference(PDU.)
			PDU. 	= GetAddress(PDU., 'DA')
			PDU.	= GetProtocolIdentifier(PDU.)
			PDU.	= GetDataCodingScheme(PDU.)
			PDU.	= GetValidityPeriod(PDU.)
			PDU.	= GetDataLength(PDU., 'UDL')
			PDU. 	= GetData(PDU., 'UD')
			end

  		when Type = "SUBMITREPORT" then do
			PDU.MTI 	= GetMessageTypeIndicator(PDU.FO, Mode)
			PDU. = GetOctet(PDU., 'FCS')
			if PDU.FCS < 128 then do
				drop PDU.FCS
				PDU. = GetBits(PDU., 'PI')
				PDU. = GetTimeStamp(PDU., 'SCTS')
				if '01'x~bitand(PDU.PI) then PDU. = GetOctet(PDU., 'PID')
				if '02'x~bitand(PDU.PI) then PDU. = GetOctet(PDU., 'DCS')
				if '04'x~bitand(PDU.PI) then do
					PDU. = GetDataLength(PDU., 'UDL')
					PDU. = GetUserDataHeaderLength(PDU.)
					PDU. = GetInformationElements(PDU.)
					PDU. = GetData(PDU., 'UD')
					end
				end
			end

		otherwise
		end
		
	drop PDU.POS
	return PDU.


::ROUTINE SetMessageTypeIndicator

	use arg ProtocolDescriptionUnit, MessageType

	if arg() < 1 then raise syntax 40.3 array ('SetMessageTypeIndicator', '2' )
	if arg() > 2 then raise syntax 40.4 array ('SetMessageTypeIndicator', '2' )

  	select
  		when MessageType = "DELIVER" 			then Flag = '00'
  		when MessageType = "DELIVERREPORT"	then Flag = '00'
  		when MessageType = "STATUSREPORT" 	then Flag = '10'
  		when MessageType = "COMMAND" 			then Flag = '10'
  		when MessageType = "SUBMIT" 			then Flag = '01'
  		when MessageType = "SUBMITREPORT" 	then Flag = '01'
  		otherwise
		raise syntax 40.904 array ('SetMessageTypeIndicator', 'MessageType',"DELIVER, DELIVERREPORT, STATUSREPORT, COMMAND, SUBMIT, SUBMITREPORT", MessageType)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '0000 0011'b, Flag)
	

::ROUTINE SetRejectDuplicates

	use arg ProtocolDescriptionUnit, Option
	
	if arg() < 1 then raise syntax 40.3 array ('SetRejectDuplicates', '1-2' )
	if arg() > 2 then raise syntax 40.4 array ('SetRejectDuplicates', '1-2' )

	Option = Option~left(1)~translate
	
  	select
  		when Option = "N" then Flag = '0'
  		when Option = "Y" then Flag = '1'
  		when Option = " " then Flag = '1'
  		otherwise
		raise syntax 40.904 array ('SetRejectDuplicates', 'Option', 'YES, NO', Option)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '0000 0100'b, Flag)
	

::ROUTINE SetValidityPeriodFormat

	use arg ProtocolDescriptionUnit, Option
	
	if arg() < 1 then raise syntax 40.3 array ('SetValidityPeriodFormat', '2' )
	if arg() > 2 then raise syntax 40.4 array ('SetValidityPeriodFormat', '2' )

  	select
  		when Option = "NOTPRESENT"	then Flag = '00'
  		when Option = "RELATIVE"	then Flag = '10'
  		when Option = "ABSOLUTE" 	then Flag = '11'
  		otherwise
		raise syntax 40.904 array ('SetValidityPeriodFormat', 'Option',"NOTPRESENT, RELATIVE, ABSOLUTE", Option)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '0001 1000'b, Flag)
	
	
::ROUTINE SetReplyPath

	use arg ProtocolDescriptionUnit, Option
	
	if arg() < 1 then raise syntax 40.3 array ('SetReplyPath', '1-2' )
	if arg() > 2 then raise syntax 40.4 array ('SetReplyPath', '1-2' )

	Option = Option~left(1)~translate
	
  	select
  		when Option = "N" then Flag = '0'
  		when Option = "Y" then Flag = '1'
  		when Option = " " then Flag = '1'
  		otherwise
		raise syntax 40.904 array ('SetReplyPath', 'Option', 'YES, NO', Option)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '1000 0000'b, Flag)
	

::ROUTINE SetUserDataHeaderIndicator

	use arg ProtocolDescriptionUnit, Option
	
	if arg() < 1 then raise syntax 40.3 array ('SetUserDataHeaderIndicator', '1-2' )
	if arg() > 2 then raise syntax 40.4 array ('SetUserDataHeaderIndicator', '1-2' )

	Option = Option~left(1)~translate
	
  	select
  		when Option = "N" then Flag = '0'
  		when Option = "Y" then Flag = '1'
  		when Option = " " then Flag = '1'
  		otherwise
		raise syntax 40.904 array ('SetUserDataHeaderIndicator', 'Option', 'YES, NO', Option)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '0100 0000'b, Flag)
	
	
::ROUTINE SetStatusReportRequest

	use arg ProtocolDescriptionUnit, Option
	
	if arg() < 1 then raise syntax 40.4 array ('SetStatusReportRequest', '1-2' )
	if arg() > 2 then raise syntax 40.4 array ('SetStatusReportRequest', '1-2' )

	Option = Option~left(1)~translate
	
  	select
  		when Option = "N" then Flag = '0'
  		when Option = "Y" then Flag = '1'
  		when Option = " " then Flag = '1'
  		otherwise
		raise syntax 40.904 array ('SetStatusReportRequest', 'Option', 'YES, NO', Option)
  		end
	
	return SetBits(ProtocolDescriptionUnit, '0010 0000'b, Flag)
		

::ROUTINE BuildMessageReference

	use arg ReferenceNumber
	
	if arg() > 1 then raise syntax 40.4 array ('BuildMessageReference', '0-1' )

   if arg(1,'Exists') then do
		if ReferenceNumber~verify('0123456789') > 0 then raise syntax 40.11 array ('BuildMessageReference', 'Reference Number', ReferenceNumber)
		if ReferenceNumber > 255 then raise syntax 93.908 array ('Reference Number', '255', ReferenceNumber)
		end
   else ReferenceNumber = 0

	MR = ReferenceNumber~d2x(2)~x2c
	
	return MR
	

::ROUTINE BuildProtocolIdentifier

	use arg Option
	
	if arg() < 1 then raise syntax 40.3 array ('BuildProtocolIdentifier', '1' )
	if arg() > 1 then raise syntax 40.4 array ('BuildProtocolIdentifier', '1' )

  	Option = Option~translate
  	select
  		when Option = "SMETOSME" 			then PID = '00000000'
  		when Option = "INTERWORKING"		then PID = '00100000'
  		when Option = "SMSTYPE0" 			then PID = '01000000'
  		when Option = "REPLACESMSTYPE1"	then PID = '01000001'
  		when Option = "REPLACESMSTYPE2"	then PID = '01000010'
  		when Option = "REPLACESMSTYPE3"	then PID = '01000011'
  		when Option = "REPLACESMSTYPE4"	then PID = '01000100'
  		when Option = "REPLACESMSTYPE5"	then PID = '01000101'
  		when Option = "REPLACESMSTYPE6"	then PID = '01000110'
  		when Option = "REPLACESMSTYPE7"	then PID = '01000111'
  		when Option = "RETURNCALL"			then PID = '01011111'
  		when Option = "SIMDATADOWNLOAD" 	then PID = '01111111'
  		otherwise
		raise syntax 40.904 array ('BuildProtocolIdentifier', 'Option',"SMETOSME, INTERWORKING, SMSTYPE0, REPLACESMSTYPE1, REPLACESMSTYPE2, REPLACESMSTYPE3, REPLACESMSTYPE4, REPLACESMSTYPE5, REPLACESMSTYPE6, REPLACESMSTYPE7, RETURNCALL, SIMDATADOWNLOAD", Option)
  		end

	return PID~b2x~x2c
	


::ROUTINE BuildDataCodingScheme

	use arg Compression, MessageClass, Alphabet
	
	if arg() > 3 then raise syntax 40.4 array ('BuildDataCodingScheme', '0-3' )

	if arg(1, 'Exists') then do
	  	select
  			when Compression = "UNCOMPRESSED"	then BIT5 = '0'
  			when Compression = "COMPRESSED"		then BIT5 = '1'
  			otherwise
			raise syntax 40.904 array ('BuildDataCodingScheme', 'Compression', "UNCOMPRESSED, COMPRESSED", Compression)
  			end
		end
	else BIT5 = '0'

	if arg(2, 'Exists') then do
		if MessageClass~verify('0123456789') > 0 then raise syntax 40.11 array ('Message Class', MessageClass)
		if MessageClass > 3 then raise syntax 93.908 array ('Message Class', '3', MessageClass)
		BIT4 = '1'
		BITS10 = MessageClass~x2b~right(2)
		end
	else do
		BIT4 = '0'
		BITS10 = '00'
		end

	if arg(3, 'Exists') then Alphabet = Alphabet~translate
							  else Alphabet = "DEFAULT"

  	select
  		when Alphabet = "DEFAULT" 	then BITS32 = '00'
  		when Alphabet = "8BIT"		then BITS32 = '01'
  		when Alphabet = "UCS2" 		then BITS32 = '10'
  		otherwise
		raise syntax 40.904 array ('BuildDataCodingScheme', 'Alphabet', "DEFAULT, 8BIT, UCS2", Alphabet)
  		end

	DCS = ('00')(BIT5)(BIT4)(BITS32)(BITS10)
	
	return DCS~b2x~x2c
	

::ROUTINE BuildUserData

	use arg DCS, Text
	
	-- TODO
	Alphabet = "7BIT"
	
	select
		when Alphabet = "7BIT" then UD = C2AlphaNumeric(Text)
		when Alphabet = "8BIT" then UD = Text
		when Alphabet = "UCS2" then nop --TODO
		otherwise
		end
		
	return UD
	
	
::ROUTINE BuildUserDataLength

	use arg Text
	
	UDL = Text~length~d2x(2)~x2c
	
	return UDL
	
	
::ROUTINE BuildValidityPeriod

	use arg ValidityPeriodFormat, ValidityPeriod
	
	if arg() < 2 then raise syntax 40.3 array ('BuildValidityPeriod', '2' )
	if arg() > 2 then raise syntax 40.4 array ('BuildValidityPeriod', '2' )

  	select
  		when ValidityPeriodFormat = 0 then VP = ''
  		when ValidityPeriodFormat = 2 then do
  			-- TODO
			--   0 to 143 				(TP-VP + 1) x 5 minutes (i.e. 5 minutes intervals up to 12 hours)
			--   144 to 167 			12 hours + ((TP-VP -143) x 30 minutes)
			--   168 to 196 			(TP-VP - 166) x 1 day
			--   197 to 255 			(TP-VP - 192) x 1 week
  			VP = ValidityPeriod~x2b~right(2)~x2c
  			end
  		when ValidityPeriodFormat = 3 then do
  			-- TODO 
  			end
  		otherwise
		raise syntax 40.904 array ('BuildValidityPeriod', 'TP-VPF',"00, 10, 11", ValidityPeriodFormat)
  		end
	
	return VP
	
	
::ROUTINE BuildAddress

	use arg DestinationAddress, TypeOfNumber, NumberingPlan
	
	if arg() < 1 then raise syntax 40.3 array ('BuildAddress', '1-3' )
	if arg() > 3 then raise syntax 40.4 array ('BuildAddress', '1-3' )

   if arg(1,'Exists') then do
   	DestinationAddress = DestinationAddress~space(0)
		if DestinationAddress~verify('+0123456789') > 0 then raise syntax 40.11 array ('BuildAddress', 'Destination Address', DestinationAddress)
		end
   else raise syntax 40.5 array ('BuildAddress', 'Destination Address' )

   if arg(2,'Exists') then do
   	TypeOfNumber = TypeOfNumber~translate
   	select
   		when TypeOfNumber = "UNKNOWN" 		then TypeOfNumber = '000'
   		when TypeOfNumber = "INTERNATIONAL" then TypeOfNumber = '001'
   		when TypeOfNumber = "NATIONAL" 		then TypeOfNumber = '010'
   		when TypeOfNumber = "NETWORK" 		then TypeOfNumber = '011'
   		when TypeOfNumber = "SUBSCRIBER" 	then TypeOfNumber = '100'
   		when TypeOfNumber = "ALPHANUMERIC" 	then TypeOfNumber = '101'
   		when TypeOfNumber = "ABBREVIATED" 	then TypeOfNumber = '110'
--   		when TypeOfNumber = "RESERVED" 		then TypeOfNumber = '111'
   		otherwise
			raise syntax 40.11 array ('BuildAddress', 'TypeOfNumber', TypeOfNumber)
   		end
   	end
   else do
   	if DestinationAddress~left(1) = '+' then TypeOfNumber = '001'
   													else TypeOfNumber = '010'
		end
		
   if arg(3,'Exists') then do
   	NumberingPlan = NumberingPlan~translate
   	select
   		when NumberingPlan = "UNKNOWN" 	then NumberingPlan = '0000'
   		when NumberingPlan = "TELEPHONE" then NumberingPlan = '0001'
   		when NumberingPlan = "DATA" 		then NumberingPlan = '0011'
   		when NumberingPlan = "TELEX" 		then NumberingPlan = '0100'
   		when NumberingPlan = "NATIONAL" 	then NumberingPlan = '1000'
   		when NumberingPlan = "PRIVATE" 	then NumberingPlan = '1001'
   		when NumberingPlan = "ERMES	" 	then NumberingPlan = '1010'
--   		when NumberingPlan = "RESERVED" 	then NumberingPlan = '1111'
   		otherwise
			raise syntax 40.11 array ('BuildAddress', 'NumberingPlan', NumberingPlan)
   		end
   	end
   else NumberingPlan = '0001'
   
   if TypeOfNumber = '101' then NumberingPlan = '0000'

  	if DestinationAddress~left(1) = '+' then DestinationAddress = DestinationAddress~substr(2)

	daLength = DestinationAddress~length
	if DaLength > 0 then do
		daLength = daLength~d2x(2)
		DestinationAddress = C2SemiOctet(DestinationAddress)
		AddressField = (((daLength)(('1')(TypeOfNumber)(NumberingPlan))~b2x)~x2c)(DestinationAddress)
		end
	else AddressField = daLength~d2x(2)~b2x~x2c

	return AddressField


::ROUTINE C2SemiOctet

	use arg String

	if String~verify('0123456789') > 0 then raise syntax 40.11 array ('C2SemiOctet', 'String', String)

	SemiOctet = ''
	xString = (String || 'FF'x)~c2x
	do i = 1 to String~length*2 by 4
		SemiOctet = SemiOctet || xString~substr(i+3,1)
		SemiOctet = SemiOctet || xString~substr(i+1,1)
		end

	return SemiOctet~x2c
	

::ROUTINE SemiOctet2C

	use arg String

	C = ''
	do i = 1 to String~length
		Z = 0~c2x~left(1)
		C1 = String~substr(i,1)~c2x~right(1)
		C2 = String~substr(i,1)~c2x~left(1)
		C = (C)((Z)(C1))
		if C2 \= 'F' then C = (C)((Z)(C2))
		end

	return C~x2c
	

::ROUTINE C2AlphaNumeric

	use arg String

	AlphaNumeric = ''
	c7 = ''
	
	do i = 1 to String~length
		c7 = String~substr(i,1)~c2x~x2b~right(7)(c7)
		if c7~length > 8 then do
			AlphaNumeric = (AlphaNumeric)(c7~right(8))~b2x
			c7 = c7~left(c7~length-8)
			end
		end
	if c7~length > 0 then AlphaNumeric = (AlphaNumeric)(c7~right(8,'0'))~b2x

	return AlphaNumeric~x2c
	
	
::ROUTINE AlphaNumeric2C

	use arg String, Septets

	c7 = ''
	c = ''
	do i = 1 to String~length
		c7 = (String~substr(i,1)~c2x~x2b)(c7)
		do until c7~length < 7
			if c~length = Septets*2 then leave -- ignore fill bits
			c = (c)('0'c7~right(7))~b2x
			c7 = c7~substr(1,c7~length-7)
			end
		end

	return c~x2c~translate(.LOCAL["7Bit-Alphabet"], xrange('00'x,'7F'x))
	
	
::ROUTINE GetFirstOctet

	use arg PDU.

	PDU.FO = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetMessageTypeIndicator

	routine = 'GetMessageTypeIndicator'

	use arg FO, Direction, Mode
		
	if arg() < 1 then raise syntax 40.3 array (routine, '1-3' )
	if arg() > 3 then raise syntax 40.4 array (routine, '1-3' )

	if arg(1, 'Omitted') then raise syntax 40.5 array (routine, 'ProtocolDescriptionUnit')

	if arg(2, 'Omitted') then Direction = 'I'
   						   else Direction = Direction~strip~left(1)~translate

	if arg(3, 'Omitted') then Mode = 'B'
   						   else Mode = Mode~strip~left(1)~translate

   if Direction \= 'I' & Direction \= 'O' then raise syntax 40.904 array (routine, 'Direction',"Incomming, Outgoing", Direction)
   if Mode \= 'T' & Mode \= 'B' then raise syntax 40.904 array (routine, 'Mode',"Text, Bit", Mode)

	TP.MTI = FO~d2x(2)~x2b~substr(7,2)~b2x~x2d

	if Mode = 'T' then do
		if Direction = 'I' then do
        	select
        		when TP.MTI = 0 then TP.MTI = "DELIVER"
        		when TP.MTI = 1 then TP.MTI = "SUBMITREPORT"
        		when TP.MTI = 2 then TP.MTI = "STATUSREPORT"
        		otherwise
        		end
			end
		else do
        	select
        		when TP.MTI = 0 then TP.MTI = "DELIVERREPORT"
        		when TP.MTI = 1 then TP.MTI = "SUBMIT"
        		when TP.MTI = 2 then TP.MTI = "COMMAND"
        		otherwise
        		end
			end
		end	
	
	return TP.MTI
	

::ROUTINE GetRejectDuplicates

	use arg FO
	
	TP.RD = FO~d2x(2)~x2b~substr(6,1)

	return TP.RD
	

::ROUTINE GetMoreMessagesToSend

	use arg FO
	
	TP.MMS = FO~d2x(2)~x2b~substr(6,1)

	return TP.MMS
	

::ROUTINE GetReplyPath

	use arg FO
	
	TP.RP = FO~d2x(2)~x2b~substr(1,1)

	return TP.RP
	

::ROUTINE GetUserDataHeaderIndicator

	use arg FO
	
	TP.UDHI = FO~d2x(2)~x2b~substr(2,1)

	return TP.UDHI
	

::ROUTINE GetStatusReportIndication

	use arg FO
	
	TP.SRI = FO~d2x(2)~x2b~substr(3,1)

	return TP.SRI

	
::ROUTINE GetStatusReportRequest

	use arg FO
	
	TP.SRR = FO~d2x(2)~x2b~substr(3,1)

	return TP.SRR

	
::ROUTINE GetValidityPeriodFormat

	use arg FO
	
	TP.VPF = FO~d2x(2)~x2b~substr(4,2)~b2x~x2d

	return TP.VPF
	
	
::ROUTINE GetMessageReference

	use arg PDU.

	PDU.MR = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.
	

::ROUTINE GetAddress

	use arg PDU., Q

	LA = (PDU.PDU~substr(PDU.POS,1)~c2x~x2d)
  	TOA = PDU.PDU~substr(PDU.POS+1,1)~c2x~x2b
  	PDU.['TO'Q] = TOA~substr(2,3)~b2x~x2d
  	PDU.['NPI'Q] = TOA~substr(5,4)~b2x~x2d
	if LA > 0 then do
   	PDU.Q = SemiOctet2C(PDU.PDU~substr(PDU.POS+2,ceil(LA/2)))
   	select
   		when PDU.['TO'Q] = 1 then PDU.Q = '+'PDU.Q   -- international number
   		otherwise
   		end
   	PDU.POS = PDU.POS+2 + ceil(LA/2)
   	end
   else do
   	-- no Address field, length is zero
   	PDU.POS = PDU.POS+2
   	end

	return PDU.
	

::ROUTINE GetServiceCentreAddress

	use arg PDU.

	LA = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	if LA > 0 then do
   	TOA = PDU.PDU~substr(PDU.POS+1,1)~c2x~x2b
   	PDU.TOSCA = TOA~substr(2,3)~b2x~x2d
   	PDU.NPISCA = TOA~substr(5,4)~b2x~x2d
   	PDU.SCA = SemiOctet2C(PDU.PDU~substr(PDU.POS+2,LA-1))
   	select
   		when PDU.TOSCA = 1 then PDU.SCA = '+'PDU.SCA   -- international number
   		otherwise
   		end
   	PDU.POS = PDU.POS+1+LA
   	end
   else do
   	-- no Address field, length is zero
   	PDU.TOSCA = ''
   	PDU.NPISCA = ''
		PDU.SCA = ''
   	PDU.POS = PDU.POS+1
   	end

	return PDU.
	

::ROUTINE GetProtocolIdentifier

	use arg PDU., Mode

	PDU.PID = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1
	
	return PDU.

	
::ROUTINE GetDataCodingScheme

	use arg PDU., Mode

	PDU.DCS = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1
	
	return PDU.

	
::ROUTINE GetValidityPeriod

	use arg PDU.
	
	select
		when PDU.VPF = 0 then do -- VP not present
			PDU.VP = ''
			end
		when PDU.VPF = 2 then do -- VP relative, integer
			PDU.VP = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
			PDU.POS = PDU.POS+1
			end
		when PDU.VPF = 3 then do -- VP semi-octet, absolute
			-- TODO
			PDU. = GetTimeStamp(PDU., 'VP')
			end
		otherwise
		end
	return PDU.

	
::ROUTINE GetTimeStamp

	use arg PDU., Q

	C = SemiOctet2C(PDU.PDU~substr(PDU.POS,7))
	YYMMDD = '12/34/56'~translate(C~substr(1,6), '123456')
	HHMMSS = '12:34:56'~translate(C~substr(7,6), '123456')
	TZ = C~substr(13,2)
	if TZ > 128 then TZ = '-'TZ-128
					else TZ = '+'TZ
	PDU.SCTS = YYMMDD', 'HHMMSS || TZ
	PDU.POS = PDU.POS+7
	return PDU.

	
::ROUTINE GetDataLength

	use arg PDU.

	PDU.UDL = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetUserDataHeaderLength

	use arg PDU.

	if GetUserDataHeaderIndicator(PDU.FO) then do
		PDU.UDHL = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
		PDU.POS = PDU.POS+1
		end

	return PDU.

	
::ROUTINE GetInformationElements

	use arg PDU.

	if GetUserDataHeaderIndicator(PDU.FO) then do
		i = 0
		p = PDU.POS + PDU.UDHL
		do until PDU.POS = p
			i = i + 1
			PDU.IE.i.IEI = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
			PDU.IE.i.IEDL = PDU.PDU~substr(PDU.POS+1,1)~c2x~x2d
			PDU.IE.i.IED = PDU.PDU~substr(PDU.POS+2,PDU.IE.i.IEDL)
			PDU.POS = PDU.POS+2+PDU.IE.i.IEDL
			end
		PDU.IE.0 = i
		end

	return PDU.

	
::ROUTINE GetData

	use arg PDU.

	Alphabet = "7BIT" -- TODO check DataCodingScheme
	
	select
		when Alphabet = "7BIT" then do
			PDU.UD = AlphaNumeric2C(PDU.PDU~substr(PDU.POS, ceil((PDU.UDL*7)/8)), PDU.UDL)
			end
		when Alphabet = "8BIT" then PDU.UD = Text
		when Alphabet = "UCS2" then PDU.UD = "-- TODO"
		otherwise
		end

	return PDU.

	
::ROUTINE GetStatus

	use arg PDU.

	PDU.UDL = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetMessageNumber

	use arg PDU.

	PDU.UDL = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetCommandType

	use arg PDU.

	PDU.CT = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetOctet

	use arg PDU., Q

	PDU.Q = PDU.PDU~substr(PDU.POS,1)~c2x~x2d
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE GetBits

	use arg PDU., Q

	PDU.Q = PDU.PDU~substr(PDU.POS,1)~c2x~x2b
	PDU.POS = PDU.POS+1

	return PDU.

	
::ROUTINE SetBits

	use arg Target, Bits, Flag

	bPos = Bits~c2x~x2b~verify('1','M')
	Flag = ('0'~copies(Bits~length*8)~overlay(Flag,bPos))~b2x~x2c

	Target = Target~bitand(Bits~bitxor('FF'x),'00'x)
	Target = Target~bitor(Flag)

	return Target
	
	
::ROUTINE ceil
	use arg x
	s=trunc(abs(x)+1)
	return trunc(x-s)+s

