/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for OMVS message suppression.                            00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "OMVS"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* IEF403I BPXAS - STARTED - TIME=12.49.16 */                           00037600
"TRAP ADD("TrapId()")",                                                 00037700
"WTO('IEF403I BPXAS *')",                                               00037800
   Globals,                                                             00037900
  "SUP ENA NORETAIN NOLOG"                                              00038000
                                                                        00038100
/* IEF404I BPXAS - ENDED - TIME=12.49.16 */                             00038200
"TRAP ADD("TrapId()")",                                                 00038300
"WTO('IEF404I BPXAS *')",                                               00038400
   Globals,                                                             00038500
  "SUP ENA NORETAIN NOLOG"                                              00038600
                                                                        00038700
                                                                        00038800
/*%INCLUDE AO$MCFE */                                                   00039000
