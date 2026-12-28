/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group EJES.                                          00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "EJES"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(EJES)"                                               00036800
                                                                        00036900
/* IGA005I: USER Z03331B  LOGGED ON  AT 19:57:52 FROM TERMINAL LT15. */ 00037000
"TRAP ADD("TrapId()")",                                                 00037100
"WTO('IGA005I *')",                                                     00037200
   Globals,                                                             00037300
  "SUP ENA NORETAIN NOLOG"                                              00037400
                                                                        00037500
/* IGA006I: USER B58283A  LOGGED OFF AT 18:27:24 FROM TERMINAL LT16. */ 00037600
"TRAP ADD("TrapId()")",                                                 00037700
"WTO('IGA006I *')",                                                     00037800
   Globals,                                                             00037900
  "SUP ENA NORETAIN NOLOG"                                              00038000
                                                                        00038100
/* IGA013I: USER user     FORCED OFF AT 12:27:31 FROM TERMINAL LT16.    00038301
            DURATION 01:29:57, REQUESTS 000209, DASD-SIO 000445. */     00038401
"TRAP ADD("TrapId()")",                                                 00039000
"WTO('IGA013I *')",                                                     00040000
   Globals,                                                             00050000
  "SUP ENA NORETAIN NOLOG"                                              00060000
"TRAP ADD("TrapId()")",                                                 00061001
"WTO('         DURATION *')",                                           00062001
   Globals,                                                             00063001
  "SUP ENA NORETAIN NOLOG"                                              00064001
                                                                        00070000
/*%INCLUDE AO$MCFE */                                                   00163000
