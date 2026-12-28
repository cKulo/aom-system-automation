/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group OMEGAMON.                                      00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "OMEGAMON"                                                  00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* OMV006I  SESSION ESTABLISHED FOR O2BCI   /MTR13F51 */                00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('OMV006I *')",                                                     00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/* OMV994I  TERMINATION REQUESTED BY OCBVT41  - REASON CODE 14 */       00037701
"TRAP ADD("TrapId()")",                                                 00037800
"WTO('OMV994I *')",                                                     00037901
   Globals,                                                             00038000
  "SUP ENA NORETAIN NOLOG"                                              00039000
                                                                        00040000
/* OMV996I  SESSION TERMINATED  FOR OCACI   /OCAVT471 */                00050001
"TRAP ADD("TrapId()")",                                                 00060001
"WTO('OMV996I *')",                                                     00070001
   Globals,                                                             00080001
  "SUP ENA NORETAIN NOLOG"                                              00090001
                                                                        00100001
/*%INCLUDE AO$MCFE */                                                   00163000
