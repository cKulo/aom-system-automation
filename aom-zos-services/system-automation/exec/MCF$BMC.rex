/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for BMC message suppression.                             00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "BMC"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* +BMC60500I RCM Journaling in effect for D28740 PD20.D2F076C */       00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('+BMC60500I *')",                                                  00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/*%INCLUDE AO$MCFE */                                                   00038400
