/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.6  2006.09.18   18:39:32.875574 */              00030105
/*                                                                      00031000
                                                                        00032000
   Build Traps for CA-Dispatch message suppression.                     00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "CADS"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036802
                                                                        00036900
/* IECTMS9 0960,333153,CADSXTAR,SYS00002,PERMANENT,4886,03261.T084627.F 00037004
   IEC205I SYS00002,CADSXTAR,CADSXTAR,FILESEQ=4886, COMPLETE VOLUME LIST00037204
   VOLS=333153,TOTALBLOCKS=3 */                                         00037404
"TRAP ADD("TrapId()")",                                                 00037600
"WTO('IECTMS9 *')",                                                     00037704
  "JOBNAME(CADS*)",                                                     00037804
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00037904
                                                                        00038004
"TRAP ADD("TrapId()")",                                                 00038104
"WTO('IEC205I *')",                                                     00038204
  "JOBNAME(CADS*)",                                                     00038304
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00038404
                                                                        00038504
/* DS51 DC013004 V1 T0 ATTACHING DRIVER FOR LINE SIM001 */              00038604
"TRAP ADD("TrapId()")",                                                 00038704
"WTO('DS51 DC013004 *')",                                               00038804
   Globals,                                                             00038904
  "SUP ENA NORETAIN NOLOG"                                              00039004
                                                                        00039104
/* DS51 DC089001 V1 TERMINAL LINE SIM001 HAS BEEN CLOSED */             00039204
"TRAP ADD("TrapId()")",                                                 00039304
"WTO('DS51 DC089001 *')",                                               00039404
   Globals,                                                             00039504
  "SUP ENA NORETAIN NOLOG"                                              00039604
                                                                        00039704
/* DS51 DC258003 V1 USER AFOP01 SIGNED ON LTERM VTMLT001 AT 05:40:05 */ 00039804
"TRAP ADD("TrapId()")",                                                 00039904
"WTO('DS51 DC258003 *')",                                               00040004
   Globals,                                                             00040104
  "SUP ENA NORETAIN NOLOG"                                              00040204
                                                                        00040304
/* DS51 DC259001 V1 USER AFOP01 SIGNED OFF LTERM VTMLT001 AT 05:40:00 */00040404
"TRAP ADD("TrapId()")",                                                 00040504
"WTO('DS51 DC259001 *')",                                               00040604
   Globals,                                                             00040704
  "SUP ENA NORETAIN NOLOG"                                              00040804
                                                                        00040904
/* DS51 DC390015 V1 OPENING LINE SIM001 */                              00041004
"TRAP ADD("TrapId()")",                                                 00041104
"WTO('DS51 DC390015 *')",                                               00041204
   Globals,                                                             00041304
  "SUP ENA NORETAIN NOLOG"                                              00041404
                                                                        00041504
/* DS51 DC900167 V1 A REQUEST FOR EXTERNAL EXTRACT HAS BEEN PROCESSED */00041604
"TRAP ADD("TrapId()")",                                                 00041704
"WTO('DS51 DC900167 *')",                                               00041804
   Globals,                                                             00041904
  "SUP ENA NORETAIN NOLOG"                                              00042004
                                                                        00042104
/* DS51 DC900191 V1 A REQUEST FOR EXTERNAL DISTRIBUTION 1 (DIST1) HAS   00042204
   BEEN PROCESSED                                                       00042304
   DS51 DC900192 V1 A REQUEST FOR EXTERNAL DISTRIBUTION 2 (DIST2) HAS   00042404
   BEEN PROCESSED */                                                    00042504
"TRAP ADD("TrapId()")",                                                 00042604
"WTO('DS51 DC90019# *')",                                               00042704
   Globals,                                                             00042804
  "SUP ENA NORETAIN NOLOG"                                              00042904
                                                                        00043004
/* DS51 DC900221 V1 A SHUTDOWN FOR EXTERNAL DISTRIBUTION 1 (DIST1) HAS  00043104
   BEEN PROCESSED                                                       00043204
   DS51 DC900222 V1 A SHUTDOWN FOR EXTERNAL DISTRIBUTION 2 (DIST2) HAS  00043304
   BEEN PROCESSED */                                                    00043404
"TRAP ADD("TrapId()")",                                                 00043504
"WTO('DS51 DC90022# *')",                                               00043604
   Globals,                                                             00043704
  "SUP ENA NORETAIN NOLOG"                                              00043804
                                                                        00044004
/*  *DC900064 REPORT INPUT I/O ERROR - JES#: JOB08380, REPORT: MSGCLASS,00045005
     JOB: TCICS5 */                                                     00047005
"TRAP ADD("TrapId()")",                                                 00049005
"WTO('DC900064 *')",                                                    00049105
   Globals,                                                             00049205
  "SUP ENA NORETAIN NOLOG"                                              00049305
                                                                        00049405
/*%INCLUDE AO$MCFE */                                                   00050003
