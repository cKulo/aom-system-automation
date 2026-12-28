/* Rexx */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

say ""
say "AOM Remote Services," TRXid~ExecQueue "started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

parse upper arg Token Parm

RC = RxWinExec("REXX" Action.Data Token Parm.Data)

/*rc = 'AFR_START_PROGRAM'('GETQ.REX')         Start APPC Interface */
rc = 'AFR_START_PROGRAM'('AFR$INIT.REX')

return
