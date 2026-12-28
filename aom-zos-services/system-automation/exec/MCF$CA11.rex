/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.05  2005.12.06   22:39:47.775901 */             00030105
/*                                                                      00031000
                                                                        00032000
   Build Traps for CA11 message suppression.                            00033002
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "CA11"                                                      00036101
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* U11-001 CA-11 - PARM RECEIVED FOR JOB N1UC0012 - PARM=P */           00037804
"TRAP ADD("TrapId()")",                                                 00038103
"WTO('U11-001 *')",                                                     00038204
   Globals,                                                             00038303
  "SUP ENA NORETAIN NOLOG"                                              00038403
                                                                        00038503
/* U11-010 CA-11 - 'P' PROCESSING COMPLETE FOR JOB N1UC0010 */          00038604
"TRAP ADD("TrapId()")",                                                 00038904
"WTO('U11-010 *')",                                                     00039004
   Globals,                                                             00039104
  "SUP ENA NORETAIN NOLOG"                                              00039204
                                                                        00039304
/* U11-046 U11RMS JOB I0PDS217 WILL INTERFACE WITH DBAS SUBSYSTEM CAL7*/00039405
"TRAP ADD("TrapId()")",                                                 00039505
"WTO('U11-046 *')",                                                     00039605
   Globals,                                                             00039705
  "SUP ENA NORETAIN NOLOG"                                              00039805
                                                                        00039905
/* U11-613 JOBNAME=A47625AX,TRACKING WITHOUT RUN HANDLER */             00040004
"TRAP ADD("TrapId()")",                                                 00040104
"WTO('U11-613 *')",                                                     00040204
   Globals,                                                             00040304
  "SUP ENA NORETAIN NOLOG"                                              00040404
                                                                        00040504
/* U11-626 JOBNAME=D2GTTFAX,PRODJOB#=5257,TERMINATED SUCCESSFULLY */    00040604
"TRAP ADD("TrapId()")",                                                 00040704
"WTO('U11-626 *')",                                                     00040804
   Globals,                                                             00040904
  "SUP ENA NORETAIN NOLOG"                                              00041004
                                                                        00042004
/* U11-646 U11TRT JOB I0PDS307 IS BEING TRACKED VIA DBAS SUBSYSTEM CAL7 00044005
                                                                    */  00044105
"TRAP ADD("TrapId()")",                                                 00044205
"WTO('U11-646 *')",                                                     00044305
   Globals,                                                             00044405
  "SUP ENA NORETAIN NOLOG"                                              00044505
                                                                        00044605
/*%INCLUDE AO$MCFE */                                                   00050004
