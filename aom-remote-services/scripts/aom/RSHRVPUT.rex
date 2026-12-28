/*REXX*/
trace i

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

parse arg TimeOut VarName VarValue

RC = shrvput('LOCAL', VarName, VarValue)
	
RESULT = 0

if TRXid~Mode = 'COMMAND' then do
	say RESULT
	return
	end

return RESULT

::REQUIRES "AOMRS.CLS"