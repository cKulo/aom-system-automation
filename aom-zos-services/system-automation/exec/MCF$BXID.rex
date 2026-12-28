/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group BADXID.                                        00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "BADXID"                                                    00036104
GrpStart  = "00:00:00"                                                  00036304
GrpStop   = "00:00:00"                                                  00036404
GrpSystem = "*"                                                         00036504
                                                                        00036703
/*%INCLUDE AO$MCFB */                                                   00037000
                                                                        00038000
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038100
                                                                        00038200
/* IST382I REQCONT FOR ID = PTRSNA1 FAILED - STATE: ACTIV NOT VALID */  00039000
"TRAP ADD("TrapID()")",                                                 00040002
"WTO('IST382I *')",                                                     00050000
   Globals,                                                             00060000
  "SUP ENA NORETAIN NOLOG"                                              00090001
                                                                        00100000
/* IST680I CONNECTION REQUEST DENIED - ID = N0259804 INVALID NETWORK */ 00101000
"TRAP ADD("TrapID()")",                                                 00102002
"WTO('IST680I *')",                                                     00103000
   Globals,                                                             00104000
  "SUP ENA NORETAIN NOLOG"                                              00105001
                                                                        00106000
/* IST1394I CPNAME = CHSWRIS1.N0259804  STATION ID = 020005D0657C */    00110000
"TRAP ADD("TrapID()")",                                                 00120002
"WTO('IST1394I *')",                                                    00130000
   Globals,                                                             00140000
  "SUP ENA NORETAIN NOLOG"                                              00150001
                                                                        00151000
/* IST081I LINE NAME = S13L1203, LINE GROUP = G13TRNL1, MAJNOD = */     00152000
"TRAP ADD("TrapID()")",                                                 00153002
"WTO('IST081I *')",                                                     00153100
   Globals,                                                             00153200
  "SUP ENA NORETAIN NOLOG"                                              00153301
                                                                        00153400
/*%INCLUDE AO$MCFE */                                                   00154000
