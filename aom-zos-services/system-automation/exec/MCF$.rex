/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   This is a sample skeleton REXX Exec to build Traps for a new         00033100
   MCF Message list.                                                    00033200
   Use the internal function TrapID() to get a unique Trap              00033300
   Identifier starting with the Execs name padded with an 8 byte        00033400
   counter.                                                             00033500
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
   GrpName   = "JES3"                                                   00036103
   GrpStart  = "00:00:00"                                               00036303
   GrpStop   = "24:00:00"                                               00036403
   GrpSystem = "*"                                                      00036503
                                                                        00036602
/*%INCLUDE AO$MCFB */                                                   00037100
                                                                        00038000
/*  Insert your Trap commands below this line !!! */                    00038100
                                                                        00038200
                                                                        00038300
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038400
                                                                        00038500
/* IST382I REQCONT FOR ID = PTRSNA1 FAILED - STATE: ACTIV NOT VALID */  00038600
"TRAP ADD("TrapID()")",                                                 00038700
"WTO('IST382I *')",                                                     00038800
   Globals,                                                             00038900
  "SUP ENA NORETAIN NOLOG"                                              00039000
                                                                        00039100
                                                                        00153200
/*  Insert your Trap commands above this line !!! */                    00153300
                                                                        00153400
/*%INCLUDE AO$MCFE */                                                   00153500
