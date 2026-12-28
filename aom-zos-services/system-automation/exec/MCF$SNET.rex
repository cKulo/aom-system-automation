/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group NETSTART.                                      00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "NETSTART"                                                  00036106
GrpStart  = "00:00:00"                                                  00036206
GrpStop   = "00:00:00"                                                  00036306
GrpSystem = "*"                                                         00036406
                                                                        00036505
/*%INCLUDE AO$MCFB */                                                   00037000
                                                                        00038000
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038104
                                                                        00038304
/* IST093I * ACTIVE */                                                  00039000
"TRAP ADD("TrapId()")",                                                 00040003
"WTO('IST093I *')",                                                     00050000
   Globals,                                                             00051004
  "SUP ENA NORETAIN NOLOG"                                              00090009
                                                                        00100000
/* IST489I VARY ACT FOR ID = SWTRNAPQ CONTINUES - CANNOT DEFINE NODE: */00110000
"TRAP ADD("TrapId()")",                                                 00120003
"WTO('IST489I *')",                                                     00130000
   Globals,                                                             00131004
  "SUP ENA NORETAIN NOLOG"                                              00152009
                                                                        00153000
/*                                                                      00163400
 IST663I INIT SELF REQUEST FAILED, SENSE=087D0001                       00163500
 IST664I REAL  OLU=ATAUA001.TTR126EY   REAL  DLU=CHSWRTS1.P62A          00163600
 IST889I SID = D9CBAB63500FB2D1                                         00163700
 IST894I ADJSSCPS TRIED  FAILURE SENSE   ADJSSCPS TRIED  FAILURE SENSE  00163800
 IST895I    XCA01           08420000        XCA02           08420000    00163900
 IST895I    ISTAPNCP        08400007                                    00164000
 IST314I END                                                            00164100
*/                                                                      00164200
"TRAP ADD("TrapId()")",                                                 00164303
"WTO('IST663I *')",                                                     00164400
   Globals,                                                             00164504
  "SUP ENA NORETAIN NOLOG"                                              00164809
                                                                        00164900
"TRAP ADD("TrapId()")",                                                 00165003
"WTO('IST664I *')",                                                     00165100
   Globals,                                                             00165204
  "SUP ENA NORETAIN NOLOG"                                              00165509
                                                                        00165600
"TRAP ADD("TrapId()")",                                                 00165703
"WTO('IST889I *')",                                                     00165800
   Globals,                                                             00165904
  "SUP ENA NORETAIN NOLOG"                                              00166209
                                                                        00166300
"TRAP ADD("TrapId()")",                                                 00166403
"WTO('IST894I *')",                                                     00166500
   Globals,                                                             00166604
  "SUP ENA NORETAIN NOLOG"                                              00166909
                                                                        00167000
"TRAP ADD("TrapId()")",                                                 00167103
"WTO('IST895I *')",                                                     00167200
   Globals,                                                             00167304
  "SUP ENA NORETAIN NOLOG"                                              00167609
                                                                        00167700
/*                                                                      00167800
 IST680I CONNECTION REQUEST DENIED - ID = V0055787 PU GEN NOT SUPPORTED 00167900
 IST1394I CPNAME = ATAUA001.V0055787  STATION ID = 020005D12276         00168000
 IST081I LINE NAME = L01810F9, LINE GROUP = XCA6SGRA, MAJNOD = XCA6SCIA 00168100
 IST314I END                                                            00168200
*/                                                                      00168300
                                                                        00168400
"TRAP ADD("TrapId()")",                                                 00168503
"WTO('IST680I *')",                                                     00168600
   Globals,                                                             00168704
  "SUP ENA NORETAIN NOLOG"                                              00169009
                                                                        00169100
"TRAP ADD("TrapId()")",                                                 00169203
"WTO('IST1394I *')",                                                    00169300
   Globals,                                                             00169404
  "SUP ENA NORETAIN NOLOG"                                              00169709
                                                                        00169800
"TRAP ADD("TrapId()")",                                                 00169903
"WTO('IST081I *')",                                                     00170000
   Globals,                                                             00170104
  "SUP ENA NORETAIN NOLOG"                                              00170409
                                                                        00171000
/*%INCLUDE AO$MCFE */                                                   00180000
