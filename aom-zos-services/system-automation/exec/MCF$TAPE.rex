/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for TAPE mount messages                                  00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "TAPE"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* IEC705I TAPE ON 0861,428532,SL,NOCOMP,TIVSM,TIVSM */                 00037001
"TRAP ADD("TrapId()")",                                                 00037300
"WTO('IEC705I *')",                                                     00037401
   Globals,                                                             00037500
  "SUP ENA NORETAIN NOLOG"                                              00037600
                                                                        00037700
/* IEC271I MESSAGE DISPLAY '325621' ON 0963 ISSUED BY JOB TIVSM */      00037801
"TRAP ADD("TrapId()")",                                                 00038101
"WTO('IEC271I *')",                                                     00038201
   Globals,                                                             00038301
  "SUP ENA NORETAIN NOLOG"                                              00038401
                                                                        00038501
/*%INCLUDE AO$MCFE */                                                   00039001
