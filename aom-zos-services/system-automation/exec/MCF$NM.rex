/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group NM.                                            00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "NETMASTER"                                                 00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* N21303 PRODUCT NETSPY (LMP=DY) REGISTERED                            00037100
   N21303 PRODUCT SNA (LMP=YX) REGISTERED                               00037200
   N21303 PRODUCT TCPIP (LMP=Y7) REGISTERED */                          00037300
"TRAP ADD("TrapId()")",                                                 00037400
"WTO('N21303 *')",                                                      00037500
   Globals,                                                             00037600
  "SUP ENA NORETAIN NOLOG"                                              00037700
                                                                        00037800
/*%INCLUDE AO$MCFE */                                                   00160000
