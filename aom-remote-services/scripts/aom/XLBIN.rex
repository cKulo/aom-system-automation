/*REXX*/
trace i

parse source Src
TRXid = .AOMrsTRX~new(Src)
--rc = trace(TRXid~TraceOpt)

RESULT = 0 xrange('20'x, 'ff'x)
RESULT = 0 '0123456789ABC@צהüײִÜß'
--RESULT = 0 .LOCAL["AOMRS.Env"]["AOEBCDIC"]
if TRXid~Mode = 'COMMAND' then do
	say RESULT
	return
	end

return RESULT

::REQUIRES "AOMRS.CLS"