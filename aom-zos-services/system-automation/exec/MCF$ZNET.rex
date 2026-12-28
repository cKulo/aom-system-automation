/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group NETSTOP.                                       00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "NETSTOP"                                                   00036106
GrpStart  = "00:00:00"                                                  00036206
GrpStop   = "00:00:00"                                                  00036306
GrpSystem = "*"                                                         00036406
                                                                        00036505
/*%INCLUDE AO$MCFB */                                                   00037000
                                                                        00038000
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038604
                                                                        00038704
/* IST105I ISTCDRDY NODE NOW INACTIVE */                                00039000
"TRAP ADD("TrapId()")",                                                 00040003
"WTO('IST105I *')",                                                     00050000
   Globals,                                                             00051004
  "SUP ENA NORETAIN NOLOG"                                              00080002
                                                                        00090000
/* IST617I DEACTIVATION IN PROGRESS FOR HOSTAUAX */                     00100000
"TRAP ADD("TrapId()")",                                                 00110003
"WTO('IST617I *')",                                                     00120000
   Globals,                                                             00121004
  "SUP ENA NORETAIN NOLOG"                                              00150002
                                                                        00160000
/* IST526I ROUTE FAILED FROM 7 TO 8 - DSA 6 - NETID ATAUA001 */         00160100
"TRAP ADD("TrapId()")",                                                 00160203
"WTO('IST526I *')",                                                     00160300
   Globals,                                                             00160404
  "SUP ENA NORETAIN NOLOG"                                              00160702
                                                                        00160800
/* IST590I CONNECTION TERMINATED FOR PU PTRDB21 ON LINE L01810F0 */     00160900
"TRAP ADD("TrapId()")",                                                 00161003
"WTO('IST590I *')",                                                     00161100
   Globals,                                                             00161204
  "SUP ENA NORETAIN NOLOG"                                              00161502
                                                                        00161600
/* IST590I CONNECTION TERMINATED FOR PU PTRDB21 ON LINE L01810F0 */     00161700
"TRAP ADD("TrapId()")",                                                 00161803
"WTO('IST590I *')",                                                     00161900
   Globals,                                                             00162004
  "SUP ENA NORETAIN NOLOG"                                              00162302
                                                                        00162400
/* IST804I CLOSE IN PROGRESS FOR CA7 OPENED BY CA7 */                   00162500
"TRAP ADD("TrapId()")",                                                 00162603
"WTO('IST804I *')",                                                     00162700
   Globals,                                                             00162804
  "SUP ENA NORETAIN NOLOG"                                              00163102
                                                                        00163200
/* IST400I TERMINATION IN PROGRESS FOR APPLID CA7 */                    00163300
"TRAP ADD("TrapId()")",                                                 00163403
"WTO('IST400I *')",                                                     00163500
   Globals,                                                             00163604
  "SUP ENA NORETAIN NOLOG"                                              00163902
                                                                        00164000
/* IST805I VTAM CLOSE COMPLETE FOR CA7 */                               00164100
"TRAP ADD("TrapId()")",                                                 00164203
"WTO('IST805I *')",                                                     00164300
   Globals,                                                             00164404
  "SUP ENA NORETAIN NOLOG"                                              00164702
                                                                        00164800
/*                                                                      00164900
 IST663I INIT SELF REQUEST FAILED, SENSE=087D0001                       00165000
 IST664I REAL  OLU=ATAUA001.TTR126EY   REAL  DLU=CHSWRTS1.P62A          00165100
 IST889I SID = D9CBAB63500FB2D1                                         00165200
 IST894I ADJSSCPS TRIED  FAILURE SENSE   ADJSSCPS TRIED  FAILURE SENSE  00165300
 IST895I    XCA01           08420000        XCA02           08420000    00165400
 IST895I    ISTAPNCP        08400007                                    00165500
 IST314I END                                                            00165600
*/                                                                      00165700
"TRAP ADD("TrapId()")",                                                 00165803
"WTO('IST663I *')",                                                     00165900
   Globals,                                                             00166004
  "SUP ENA NORETAIN NOLOG"                                              00166302
                                                                        00166400
"TRAP ADD("TrapId()")",                                                 00166503
"WTO('IST664I *')",                                                     00166600
   Globals,                                                             00166704
  "SUP ENA NORETAIN NOLOG"                                              00167002
                                                                        00167100
"TRAP ADD("TrapId()")",                                                 00167203
"WTO('IST889I *')",                                                     00167300
   Globals,                                                             00167404
  "SUP ENA NORETAIN NOLOG"                                              00167702
                                                                        00167800
"TRAP ADD("TrapId()")",                                                 00167903
"WTO('IST894I *')",                                                     00168000
   Globals,                                                             00168104
  "SUP ENA NORETAIN NOLOG"                                              00168402
                                                                        00168500
"TRAP ADD("TrapId()")",                                                 00168603
"WTO('IST895I *')",                                                     00168700
   Globals,                                                             00168804
  "SUP ENA NORETAIN NOLOG"                                              00169102
                                                                        00169200
/*                                                                      00169300
 IST680I CONNECTION REQUEST DENIED - ID = V0055787 PU GEN NOT SUPPORTED 00169400
 IST1394I CPNAME = ATAUA001.V0055787  STATION ID = 020005D12276         00169500
 IST081I LINE NAME = L01810F9, LINE GROUP = XCA6SGRA, MAJNOD = XCA6SCIA 00169600
 IST314I END                                                            00169700
*/                                                                      00169800
                                                                        00169900
"TRAP ADD("TrapId()")",                                                 00170003
"WTO('IST680I *')",                                                     00170100
   Globals,                                                             00170204
  "SUP ENA NORETAIN NOLOG"                                              00170502
                                                                        00170600
"TRAP ADD("TrapId()")",                                                 00170703
"WTO('IST1394I *')",                                                    00170800
   Globals,                                                             00170904
  "SUP ENA NORETAIN NOLOG"                                              00171202
                                                                        00171300
"TRAP ADD("TrapId()")",                                                 00171403
"WTO('IST081I *')",                                                     00171500
   Globals,                                                             00171604
  "SUP ENA NORETAIN NOLOG"                                              00171902
                                                                        00172000
/*%INCLUDE AO$MCFE */                                                   00180000
