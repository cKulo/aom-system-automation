/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

parse arg Name TraceOpt

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'Initialization of WindowsRegistry Class failed'
	exit
	end

if Registry~open(Registry~Local_Machine, Registry~Key'\Settings\RUNOPTS') \= 0 then do
	hKey = Registry~Current_Key
	Registry~create(hKey, Name~translate)
	if Registry~open(hKey, Name~translate) \= 0 then do
		Registry~setvalue(, 'TraceOption', TraceOpt, "NORMAL")
	   say 'Trace Options set to' TraceOpt 'for' Name
	   Registry~close
	   end
	else do
	   say 'Unable to update windows registry key' Name~translate
		end
	Registry~close(hKey)
	end
else do
   say 'Unable to set Trace Options set for' Name
	end
	
::REQUIRES 'AOMRS.CLS'
