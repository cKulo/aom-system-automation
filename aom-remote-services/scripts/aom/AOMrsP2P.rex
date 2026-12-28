/*--------------------------------------------------------------------------*/
/* REXX                                                                     */
/*    Parameters:                                                           */
/*      Port:   server port number (optional)                               */
/*                                                                          */
/*--------------------------------------------------------------------------*/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, AF/Operator Peer to Peer Server started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end


mParm = .PARSE~new
mParm~syntax("")
mParm~syntax("  Syntax:")
mParm~syntax("")
mParm~syntax("  AOMrsP2P    [ PORT( port-number ) ]")
mParm~syntax("")

mParm~keywd("PORTKEYWD default('PORT')")
mParm~name("PORT subfield(PORTFLD)")
mParm~subf("PORTFLD")
mParm~ident("PORTNUM INTEG default('1604') prompt('Port Number') help('Port Number')")

mParm~endp

PDL. = mParm~parse(arg(1), 'HELP')
if PDL.SYNTAX > 0 then return

Port = PDL.PORTNUM.DATA.1

aP2PServer = .AOMp2pServer~new(Port)  
aP2PServer~startAccepting              /* method inherited from "tcpServer" */    
aP2PServer~terminate                   /* terminate all client sessions     */    
aP2PServer~shutdown                    /* shutdown the server               */                    

/****************************************************************************/

::REQUIRES "AOMRS.CLS"
::REQUIRES "AOMRSP2P.CLS"
::REQUIRES "PARSE.CLS"
