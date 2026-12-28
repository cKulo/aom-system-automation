/*REXX*/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

--if RxFuncQuery('RxCommLoadFuncs') then do
	call RxFuncAdd 'RxCommLoadFuncs', 'RXCOMM', 'RxCommLoadFuncs'
	call RxCommLoadFuncs 'NOLOGO'
--	end

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'ERROR  Initialization of WindowsRegistry Class failed'
	return 'ERROR'
	end

COMport = Registry~GetSettings("COMport")
COMinit = Registry~GetSettings("COMinit")
COMmode = Registry~GetSettings("COMmode")

parse arg Group Extension Number Option

CR = '0D'x
ExtNumber = Number~changestr('+43','0')

ServiceNumber = '*22*' || Extension || Extension || '0' || ExtNumber || '#'

RC = SysSetPriority('REALTIME', 'ABOVE_NORMAL')

PageMsg = 'NOK  Extension' Extension 'not set to' Number

do iFactor = 1 to 5
	SRC = SetExtension()
	if SRC \= 0 then leave
	end

if SRC = 1 then do
   if Option~translate~wordpos('NOCALL') = 0 then do
   	call TestExtension
   	end
   else do
   	say 'Phone call suppressed on users request ...'
   	end
   end
else do
	say 'Manual setup required, please dial: *22*' Extension Extension '0' Number '#'
	end

say PageMsg

parse value CCqPUT('ACQ' 60 '/'Group'/'Number'/') with RC Message
say 'AOMrsCC setup 'word('done failed',min(RC,1)+1)', rc='RC', 'Message

if Option~translate~wordpos('NOPAGE') = 0 then do
--  	parse value PAGEqPUT('?' 60 Number 'AOMRS:' PageMsg) with RC Message
  	parse value CCqPUT('SMS' 60 Number 'AOMRS:' PageMsg) with RC Message
  	say 'Page call 'word('done failed',min(RC,1)+1)', rc='RC', 'Message
  	end
else do
	say 'Page call suppressed on users request ...'
	end

RC = SysSetPriority('NORMAL', 'NORMAL')
return 'FAILED'

	
SetExtension:

--	rc 0 .... Failed, retry available
-- rc 1 .... Done
-- rc -1 ... Failed, retry not available

	
	hCommPort = RxCommOpen( COMport )
	if hCommPort > 0 then do
		rc = RxCommSetState( hCommPort, ComMode)
		rc = RxCommSetTimeouts( hCommPort, 100, 0, 0, 0, 0)
		Remaining = RxCommWrite( hCommPort, 0, COMinit || CR )
		input = RxCommRead( hCommPort, 500)
		If pos('OK',input) > 0 then do
   		Remaining = RxCommWrite( hCommPort, 0, 'ATDT'ServiceNumber || CR )
   		input = RxCommRead( hCommPort, 10)
   		if pos('STOP !', input) > 0 then do
	   		Remaining = RxCommWrite( hCommPort, 0, 'ATZ0' || CR)
	   		say 'STOP reveived from modem at'COMPort '...'
   			SetRC = 0
   			end
   		else do
      		Event = RxCommWaitEvent( hCommPort, '1FFF' )
--				rc = RxCommSetTimeouts( hCommPort, -1, -1, 5000, 0, 0)
   			input = RxCommRead( hCommPort,50 )
   			select
--      			when pos('BUSY', input) > 0 then do         /* good condition */
   				when pos('NO CARRIER', input) > 0 then do
	      			PageMsg = 'NOK  Extension' Extension 'not set to' Number
	      			SetRC = -1
   					end
   				otherwise
      			PageMsg = 'OK  Extension' Extension 'set to' Number
      			SetRC = 1
   				end
      		end
   		end
   	else do
   		-- no OK from modem
   		Remaining = RxCommWrite( hCommPort, 0, 'ATZ0' || CR)
   		say 'No OK from Modem at' COMPort '...'
   		SetRC = 0
   		end
   	end

	RC = RxCommClose(hCommPort)

	return SetRC


TestExtension:

	hCommPort = RxCommOpen( COMport )
	if hCommPort > 0 then do
		rc = RxCommSetTimeouts( hCommPort, 100, 0, 0, 0, 0)
		Remaining = RxCommWrite( hCommPort, 0, COMinit || CR )
		input = RxCommRead( hCommPort, 500)
		Remaining = RxCommWrite( hCommPort, 0, 'ATDT'Extension || CR )
		input = RxCommRead( hCommPort, 500 )
		Event = RxCommWaitEvent( hCommPort, '1FFF' )
		input = RxCommRead( hCommPort, 500 )
		call RxCommClose hCommPort
		select
			when pos('NO CARRIER', input) > 0 then do
				PageMsg = 'NOK  Extension set, but Phone call failed: NO CARRIER'
  				say 'Phone call failed for number' Extension ': NO CARRIER'
				end
			otherwise
			say 'Phone call done for number' Extension 
			end
		end
	else do
		say 'Phone call failed for number' Extension 
		PageMsg = 'NOK  Extension set, but Phone call failed: INV HANDLE'
		end

	return

::REQUIRES "AOMRS.CLS"
