/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

parse arg Token .

AO. = GLBVGET(Token)

call PutTrapData TRXid AO.

::REQUIRES 'AOMRS.CLS'