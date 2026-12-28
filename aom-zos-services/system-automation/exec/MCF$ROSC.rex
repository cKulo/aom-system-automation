/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group ROSCOE.                                        00033000
                                                                        00033100
*/                                                                      00033200
                                                                        00033300
   GrpName   = "ROSCOE"                                                 00033400
   GrpStart  = "00:00:00"                                               00033500
   GrpStop   = "24:00:00"                                               00033600
   GrpSystem = "*"                                                      00033700
                                                                        00033800
/*%INCLUDE AO$MCFB */                                                   00033900
                                                                        00034000
Globals = "JOBNAME(*)"                                                  00038000
                                                                        00038100
/* RCS012I: ROSCOE  /node: SUCCESSFUL CONNECT    <VTAM>                 00038200
   RCS012I: ROSCOE  /node: SUCCESSFUL DISCONNECT <VTAM> */              00038300
"TRAP ADD("TrapID()")",                                                 00038500
"WTO('RCS012I: *')",                                                    00038600
   Globals,                                                             00038700
  "SUP ENA NORETAIN NOLOG"                                              00038800
                                                                        00038900
/* RCS666I-1: TERMINAL=node REQ=23 R15=04 R0=10 RTNCD=10 FDBK2=09       00039000
   RLEN=0000 */                                                         00039100
"TRAP ADD("TrapID()")",                                                 00039200
"WTO('RCS666I-1: *')",                                                  00039300
   Globals,                                                             00039400
  "SUP ENA NORETAIN NOLOG"                                              00039500
                                                                        00039600
/* RCS666I-2: SSENSEI=00 SSENSMI=00 USENSEI=0000 RH3=00 CHN=10 RTYPE=0C 00039700
   CONTROL=800000 */                                                    00039800
"TRAP ADD("TrapID()")",                                                 00039900
"WTO('RCS666I-2: *')",                                                  00040000
   Globals,                                                             00040100
  "SUP ENA NORETAIN NOLOG"                                              00040200
                                                                        00040300
/* ROS120I: LINE 020 JOB00867  job 11.40.17 03/07/03 C17771A            00040400
   ROS120I: Line 016 userid                 node <SIGNON>      */       00040500
"TRAP ADD("TrapID()")",                                                 00040600
"WTO('ROS120I: *')",                                                    00040700
   Globals,                                                             00040800
  "SUP ENA NORETAIN NOLOG"                                              00040900
                                                                        00041000
/* ROS204I: DATA SET FACILITY STATISTICS:                               00041100
   ROS204I: DSNCLIST VALUE FOR THIS EXECUTION      = 00000100 (00005K)  00041200
   ROS204I: DSNCLIST VALUE SUFFICIENT/INSUFFICIENT = N/A                00041300
   ROS204I: CATALOG LIST REQUESTS/AVG. NO. ENTRIES = N/A                00041400
   ROS204I: DSNINDEX VALUE FOR THIS EXECUTION      = 00008192 (00008K)  00041500
   ROS204I: DSNINDEX VALUE SUFFICIENT/INSUFFICIENT = 00000138/00000000  00041600
*/                                                                      00041700
"TRAP ADD("TrapID()")",                                                 00041800
"WTO('ROS204I: *')",                                                    00041900
   Globals,                                                             00042000
  "SUP ENA NORETAIN NOLOG"                                              00042100
                                                                        00043000
/* ROS300I: SHUTDOWN COMPLETE */                                        00043100
"TRAP ADD("TrapID()")",                                                 00043200
"WTO('ROS300I: *')",                                                    00043300
   Globals,                                                             00043400
  "SUP ENA NORETAIN NOLOG"                                              00043500
                                                                        00043600
/* ROS502E:(CLOC) SIMLOGON FAILED; LOCATION=P41W     R15=04 R0=16       00043700
   FDBK2=00 */                                                          00043800
"TRAP ADD("TrapID()")",                                                 00043900
"WTO('ROS502E: *')",                                                    00044000
   Globals,                                                             00044100
  "SUP ENA NORETAIN NOLOG"                                              00044200
                                                                        00044300
/* ROS602I: LOSTERM ENTERED FOR node, REASON CODE =020 */               00044400
"TRAP ADD("TrapID()")",                                                 00044500
"WTO('ROS602I: *')",                                                    00044600
   Globals,                                                             00044700
  "SUP ENA NORETAIN NOLOG"                                              00044800
                                                                        00044900
/* ROS603I: NSEXIT ENTERED FOR node, REQUEST= CLEANUP  */               00045000
"TRAP ADD("TrapID()")",                                                 00045100
"WTO('ROS603I: *')",                                                    00045200
   Globals,                                                             00045300
  "SUP ENA NORETAIN NOLOG"                                              00045400
                                                                        00045500
/* ROS750E: SAVAWS NOT CREATED FOR USER userid */                       00045600
"TRAP ADD("TrapID()")",                                                 00045700
"WTO('ROS750E: *')",                                                    00045800
   Globals,                                                             00045900
  "SUP ENA NORETAIN NOLOG"                                              00046000
                                                                        00047000
/*%INCLUDE AO$MCFE */                                                   00050000
