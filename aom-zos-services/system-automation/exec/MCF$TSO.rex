/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for TSO message suppression.                             00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "TSO"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*) JOBTYPE(TSU)"                                     00036800
                                                                        00036900
/* IEF125I Z02033B - LOGGED ON - TIME=13.59.35 */                       00037000
"TRAP ADD("TrapId()")",                                                 00037100
"WTO('IEF125I *')",                                                     00037200
   Globals,                                                             00037300
  "SUP ENA NORETAIN NOLOG"                                              00037400
                                                                        00037500
/* IEF126I B38491A - LOGGED OFF - TIME=12.48.49 */                      00037600
"TRAP ADD("TrapId()")",                                                 00037700
"WTO('IEF126I *')",                                                     00037800
   Globals,                                                             00037900
  "SUP ENA NORETAIN NOLOG"                                              00038000
                                                                        00039000
/* IEF450I B96391A IKJTSO IKJTSO - ABEND=S622 U0000 REASON=00000000 */  00039102
"TRAP ADD("TrapId()")",                                                 00039402
"WTO('IEF450I *')",                                                     00039502
   Globals,                                                             00039602
  "SUP ENA NORETAIN NOLOG"                                              00039702
                                                                        00039802
/* IKT100I USERID B96391A   CANCELED DUE TO UNCONDITIONAL LOGOFF */     00039902
"TRAP ADD("TrapId()")",                                                 00040002
"WTO('IKT100I *')",                                                     00040102
   Globals,                                                             00040202
  "SUP ENA NORETAIN NOLOG"                                              00040302
                                                                        00040402
/* IKJ606I TSOLOGON REJECTED. USERID A96741A IN USE */                  00040503
"TRAP ADD("TrapId()")",                                                 00040603
"WTO('IKJ606I *')",                                                     00040703
   Globals,                                                             00040803
  "SUP ENA NORETAIN NOLOG"                                              00040903
                                                                        00041003
                                                                        00042003
/*%INCLUDE AO$MCFE */                                                   00050000
