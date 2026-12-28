--
--
--		TAP.CLS 
--
--		Object REXX Class Definition for TAP (Telocator Alphanumeric Protocol)
--    Version 1.00	
--	
--		(c)  Copyright Christian Kulovits 2002. All Rights Reserved.
--	
--
--		Implements Telocator Alphanumeric Protocol  Version 1.8.
--
--


if RxFuncQuery('RxCommLoadFuncs') then do
	call RxFuncAdd 'RxCommLoadFuncs', 'RXCOMM', 'RxCommLoadFuncs'
	call RxCommLoadFuncs
	end


::REQUIRES "AOMRS.CLS"


/*--------------------------------------------------------------------------*/
::CLASS TAP PUBLIC
/*--------------------------------------------------------------------------*/

::METHOD DefaultName ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD init
/*--------------------------------------------------------------------------*/
	expose Title Method ServiceNumber Win. GLB.

	self~defaultname = 'The TAP class'

	GLB.TraceOpt = 'O'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)
	
	use arg Title, Method, ServiceNumber

	EOT = '04'x
	ACK = '06'x
	CR  = '0D'x
	NAK = '15'x
	ESC = '1B'x
	RS  = '1E'x

	self~ack        = CR || ACK || CR
	self~nak        = CR || NAK || CR
	self~eot        = EOT || CR
	self~esceot     = ESC || EOT || CR
	self~rs         = CR || RS || CR
	self~GoAhead    = ESC || "[p" /*|| CR*/
	
	RC = RxCommInit('Win.')
--	Win.EV_RXCHAR = '00000001'
--	Win.EV_RXFLAG = '00000002'
	

/*--------------------------------------------------------------------------*/
::METHOD ack           ATTRIBUTE
::METHOD nak           ATTRIBUTE
::METHOD eot           ATTRIBUTE
::METHOD esceot        ATTRIBUTE
::METHOD rs            ATTRIBUTE
::METHOD GoAhead       ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD connect
/*--------------------------------------------------------------------------*/
	expose Title Method ServiceNumber Modem hCommPort Win. GLB.

	rc = trace(GLB.TraceOpt)

	use arg ComPort, ModemInitString, ComMode

	Mode = 'parity=e data=7 stop=1 xon=off baud=9600 odsr=off octs=off dtr=on idsr=off rts=on'
   if arg(3, 'Omitted') then ComMode = Mode
                        else if ComMode = '' then ComMode = Mode

	CR = '0D'x
	LF = '0A'x
	
	hCommPort = RxCommOpen( COMport )
	if hCommPort > 0 then do
--		rc = RxCommSetState( hCommPort, 'parity=e data=7 stop=1 xon=off baud=9600 odsr=off octs=off dtr=on idsr=off rts=on')
		rc = RxCommSetState( hCommPort, ComMode)
		rc = RxCommSetTimeouts( hCommPort, 100, 0, 0, 0, 0)

		if arg(2, 'Exists') then if ModemInitString \= '' then do
			Remaining = RxCommWrite( hCommPort, 0, ModemInitString || CR)

         input = RxCommRead( hCommPort, 500 )
   
         if input = "" then do
            rc = RxCommClearError( hCommPort)
   	      input = RxCommRead( hCommPort )
   	      end
   	   end
         
		Remaining = RxCommWrite( hCommPort, 0, 'ATDT'ServiceNumber || CR )
		if Remaining < 0 then do
		   say ERROR
		   signal ModemError
		   end
		   
		do forever
		   Event = RxCommWaitEvent( hCommPort, '1FFF' )
		   if Event = 0 then do
		   	rc = RxCommClearError( hCommPort) /*, 'CommError.', 'CommStat.')*/
				say CE_Dns
				say CE_Ioe
				say CE_Oop
				say CE_Pto
				say CE_Mode
				say CE_Break
				say CE_Frame
				say CE_Rxover
				say CE_Txfull
				say CE_Overrun
				say CE_Rxparity

				say fCtsHold
				say fDsrHold
				say fRlsdHold
				say fXoffHold
				say fXoffSent
				say fEof
				say fTxim

				say cbInQue
				say cbOutQue
		      input = RxCommRead( hCommPort)
		      signal ModemError
				end
				
			if bitand(Event, Win.EV_RXCHAR) = Win.EV_RXCHAR then do
		      input = RxCommRead( hCommPort,, 100)
		      end
			if bitand(Event, Win.EV_RXFLAG) = Win.EV_RXFLAG then do
		      input = RxCommRead( hCommPort,, 100)
		      end

			if pos('CONNECT',input) > 0     Then Return 'CONNECT'

		   if pos('NO CARRIER',input) > 0  then leave
			if pos('BUSY',input) > 0        Then leave
			if pos('NO CARRIER',input) > 0  Then leave
			if pos('NO DIALTONE',input) > 0 Then leave
			if pos('NO ANSWER',input) > 0   Then leave
			End

	   call RxCommClose hCommPort

		if pos('BUSY',input) > 0        Then Return 'BUSY'
		if pos('NO CARRIER',input) > 0  Then Return 'NOCARRIER'
		if pos('NO DIALTONE',input) > 0 Then Return 'NODIALTONE'
		if pos('NO ANSWER',input) > 0   Then Return 'NOANSWER'

		End
	else do
		Return 'ERROR'
		end

	Return Line
	
ModemError:
   call RxCommClose hCommPort
	Return 'ERROR'
	

/*--------------------------------------------------------------------------*/
::METHOD logon
	expose Title Method ServiceNumber Modem hCommPort GLB.
/*--------------------------------------------------------------------------*/
	rc = trace(GLB.TraceOpt)

	CR  = '0D'x
	LF = '0A'x
	ESC = '1B'x

/*	signal on syntax */
/*	signal on halt */
/*	signal on notready */

	/* Start des Dialogs durch CR */
	step.1.send = CR
	step.1.response = 'ID='

	/* Senden der logon Bestaetigung */
	step.2.send = ESC || 'PG1' || CR 
/* step.2.response = self~ACK */

	/* Warten auf go ahead Message */
/*	step.3.send = ''*/
/*	step.3.response = self~GoAhead*/
	step.2.response = self~GoAhead

	rc = RxCommSetTimeouts( hCommPort, 60, 0, 0, 0, 0)
	
	do i = 1 to 2
		pending = RxCommWrite( hCommPort, 0, step.i.send )
		Expected = step.i.response
		Received = ''

		rc = RxCommSetMask( hCommPort, '1FFF')

		Do forever
		   Event = x2c(RxCommWaitEvent( hCommPort ))
	      input = RxCommRead( hCommPort,, 100)
			Received = Received || input

			If pos(Expected,Received) > 0 then leave
			If pos(self~ESCEOT,Received) > 0 then do                   /* beginn disconnect */
			   Say Received~translate('', xrange('00'x,'1f'x))~space
			   Say 'Logon failed, disconnect received from paging terminal'
			   Return -1
			   end
			If pos('NO CARRIER',Received) > 0 then Return -1
			End
		End

	Return 0

	Notready: 
	Say 'Not Ready Condition raised '
	Return -1


/*--------------------------------------------------------------------------*/
::METHOD SendMessage
/*--------------------------------------------------------------------------*/
	expose Title Method ServiceNumber Modem hCommPort GLB.

	rc = trace(GLB.TraceOpt)

	use arg pid, msg

	STX = '02'x
	ETX = '03'x
	CR  = '0D'x
	LF  = '0A'x

	InvalidASCII = xrange('00'x,'1f'x) || xrange('7f'x,'ff'x) 
	msg = msg~translate(, InvalidASCII, '.')

	if msg~length > 160 then do
		say 'Message truncated at 160 characters'
		msg = msg~left(160)
		end
		
	TAPmsg = STX || pid || CR || msg || CR || ETX
	TAPmsg = TAPmsg || CheckSum(TAPmsg) || CR

	say copies('-',79)
	say Title 
	say 'PID        : ' PID
	say 'Message    : ' msg
/*	say 'Message    : ' TAPmsg~translate('', xrange('00'x,'1f'x), '.')*/
/*	say 'Message (X): ' TAPmsg~c2x*/

	rc = RxCommSetTimeouts( hCommPort, 60, 0, 0, 0, 0)

	do i = 1 to 3                              /* max number of retries after transmission errors       */
	   if i > 1 then Say 'Transmission error, sending last block again ('i')'
		pending = RxCommWrite( hCommPort, 0, TAPmsg )
		Received = ''

		Do forever
		   Event = RxCommWaitEvent( hCommPort, '1FFF' )
	      input = RxCommRead( hCommPort,, 100)
			Received = Received || input
			If pos(self~ACK,Received) > 0 then do                      /* Ok, send next block */
			   Received = Received~translate('', xrange('00'x,'1f'x))~space
			   Say Received
				Return 0 1 Received
				end
			If pos(self~NAK,Received) > 0 then do                      /* Checksum or transmission error, send last block again */
			   Say Received~translate('', xrange('00'x,'1f'x))~space
			   iterate i
			   end
			If pos(self~RS,Received) > 0 then do                       /* Abandon current Transaction, e.g. invalid pager ID  */
			   Received = Received~translate('', xrange('00'x,'1f'x))~space
			   Say Received
			   Say 'SendMsg failed, message request rejected'
			   Return 8 1 Received                                     /* continue with next message */
			   end
			If pos(self~ESCEOT,Received) > 0 then do                   /* beginn disconnect */
			   Received = Received~translate('', xrange('00'x,'1f'x))~space
			   Say Received
			   Say 'SendMsg failed, disconnect received from paging terminal'
			   Return 8 0 msg Received
			   end
			If pos('NO CARRIER',Received) > 0 then do                  /* disconnected */
				msg = 'SendMsg failed, disconnected ......'
				Say msg
				Return 8 0 msg
				end
			End
		End

	msg = 'Message failed, retry limit exceeded ...'
	say msg
	Return 8 0 msg                               /* retry limit exceeded  */

/*--------------------------------------------------------------------------*/
::METHOD disconnect
/*--------------------------------------------------------------------------*/
	expose Modem hCommPort GLB.

	rc = trace(GLB.TraceOpt)
	rc = RxCommSetTimeouts( hCommPort, 50, 0, 0, 0, 0)

	do i = 1 to 3
		tic = Time('Long')
		pending = RxCommWrite( hCommPort, 0, self~EOT )
		Received = ''
		Do forever
	      input = RxCommRead( hCommPort,, 100)
			Received = Received || input

			If pos(self~ESCEOT,Received) > 0 then do
			   Say Received~translate('', xrange('00'x,'1f'x))~space
			   Say 'Disconnect received from paging terminal'
			   leave i
			   end
			If pos(self~RS,Received) > 0 then do
			   Say Received~translate('', xrange('00'x,'1f'x))~space
			   Say 'Message request rejected, invalid pager ID' PID
			   leave i
			   end
			If pos(self~NAK,Received) > 0 then do
			   Say Received~translate('', xrange('00'x,'1f'x))~space
			   iterate i
			   end
			If pos('NO CARRIER',Received) > 0 then do
				Say 'Disconnected ......'
				leave i
				end
			end
		end
	
   call RxCommClose hCommPort
	Return 0

/*--------------------------------------------------------------------------*/
::ROUTINE CheckSum
/*--------------------------------------------------------------------------*/
	use arg String
	CCC = ''
	dec = 0

	Do i = 1 to String~length
		dec = dec + String~substr(i,1)~c2d
		End

	hex = dec~d2x~right(3)

	Do i = 1 To 3
		CCC = CCC || hex~substr(i,1)~right(2,'3')
		End

	Return CCC~x2c