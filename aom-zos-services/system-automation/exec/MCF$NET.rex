/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group NET.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "NET"                                                       00038107
GrpStart  = "00:00:00"                                                  00038207
GrpStop   = "24:00:00"                                                  00038307
GrpSystem = "*"                                                         00038407
                                                                        00038505
/*%INCLUDE AO$MCFB */                                                   00038606
                                                                        00038706
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038804
                                                                        00038904
/* IST093I PTR1000 ACTIVE */                                            00039000
"TRAP ADD("TrapId()")",                                                 00040003
"WTO('IST093I PTR*')",                                                  00050000
   Globals,                                                             00051004
  "SUP ENA NORETAIN NOLOG"                                              00090002
                                                                        00100000
/* IST259I INOP RECEIVED FOR PTR1310 CODE = 04 */                       00100108
"TRAP ADD("TrapId()")",                                                 00100208
"WTO('IST259I *')",                                                     00100308
   Globals,                                                             00100408
  "SUP ENA NORETAIN NOLOG"                                              00100508
                                                                        00100608
/* IST435I UNABLE TO RECORD ON TUNSTATS FILE, CODE=20 */                00101008
"TRAP ADD("TrapId()")",                                                 00102008
"WTO('IST435I *')",                                                     00103008
   Globals,                                                             00104008
  "SUP ENA NORETAIN NOLOG"                                              00105008
                                                                        00106008
/* IST489I VARY ACT FOR ID = SWTRNAPQ CONTINUES - CAN */                00110000
"TRAP ADD("TrapId()")",                                                 00120003
"WTO('IST489I *')",                                                     00130000
   Globals,                                                             00140004
  "SUP ENA NORETAIN NOLOG"                                              00152002
                                                                        00153000
/* IST530I runame PENDING FROM fromnetid TO tonetid FOR fornodename */  00162009
"TRAP ADD("TrapId()")",                                                 00162103
"WTO('IST530I *')",                                                     00162209
   Globals,                                                             00162304
  "SUP ENA NORETAIN NOLOG"                                              00162702
                                                                        00162800
/* IST590I type action FOR PU puname ON LINE linename */                00162909
"TRAP ADD("TrapId()")",                                                 00163009
"WTO('IST590I *')",                                                     00163109
   Globals,                                                             00163209
  "SUP ENA NORETAIN NOLOG"                                              00163309
                                                                        00163409
/* IST619I ID = PTR1310 FAILED - RECOVERY IN PROGRESS */                00163509
"TRAP ADD("TrapId()")",                                                 00163609
"WTO('IST619I *')",                                                     00163709
   Globals,                                                             00163809
  "SUP ENA NORETAIN NOLOG"                                              00163909
                                                                        00164009
/* IST621I RECOVERY SUCCESSFUL FOR NETWORK RESOURCE PTR1310 */          00164109
"TRAP ADD("TrapId()")",                                                 00164209
"WTO('IST261I *')",                                                     00164309
   Globals,                                                             00164409
  "SUP ENA NORETAIN NOLOG"                                              00164509
                                                                        00164609
/*%INCLUDE AO$MCFE */                                                   00165001
