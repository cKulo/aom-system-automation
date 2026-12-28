/*REXX*/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

--if RxFuncQuery('RxCommLoadFuncs') then do
	call RxFuncAdd 'RxCommLoadFuncs', 'RXCOMM', 'RxCommLoadFuncs'	-- Start of SETONCALL
	call RxCommLoadFuncs 'NOLOGO'
--	end

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'ERROR  Initialization of WindowsRegistry Class failed'
	return 'ERROR'  -- End of SETONCALL
	end

parse arg Group Number Option

RC = SysSetPriority('REALTIME', 'ABOVE_NORMAL')

parse value SetExtension(Group Number) with RC Message

if RC = 1 then do
	PageMsg = Message  -- "Extension for Group ONCALL-xxx set from +4369917662816 to +4369917662816"
   parse value CCqPUT('ACQ' 60 '/'Group'/'Number'/') with RC Message
   say 'AOMrsCC setup 'word('done failed',min(RC,1)+1)', rc='RC', 'Message
   
   if Option~translate~wordpos('NOPAGE') = 0 then do
   	parse var PageMsg . 'from' FromNumber 'to' ToNumber . 
     	parse value CCqPUT('SMS' 60 FromNumber~strip 'AOMRS:' PageMsg) with . .
     	parse value CCqPUT('SMS' 60   ToNumber~strip 'AOMRS:' PageMsg) with RC Message
     	say 'Page call 'word('done failed',min(RC,1)+1)', rc='RC', 'Message
     	end
   else do
		PageMsg = 'NOK  Extension for Group' Group 'not set to' Number
   	say 'Page call suppressed on users request ...'
   	end
   end
else do
	PageMsg = "SetExtension failed for Group" Group Number". You must perform this operation yourself"
  	parse value CCqPUT('SMS' 60 Number 'AOMRS:' PageMsg) with . .

	end

RC = SysSetPriority('NORMAL', 'NORMAL')
return 'FAILED'  -- End of SETONCALL


::REQUIRES "AOMRS.CLS"
