/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.03  2004.08.11   15:04:01.477296 */             00030103
/*                                                                      00031000
                                                                        00032000
   Build Traps for CICS message suppression                             00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "CICS"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* +DFHME0116 CICST5 (Module:DFHMEME) CICS symptom string for message   00037000
    DFHZC3479 is PIDS/565501800 LVLS/410 MS/DFHZC3479 RIDS/DFHZNAC      00037100
    PTFS/UQ11895 PRCS/00000001 */                                       00037200
"TRAP ADD("TrapId()")",                                                 00037400
"WTO('+DFHME0116 *')",                                                  00037500
   Globals,                                                             00037600
  "SUP ENA NORETAIN NOLOG"                                              00037700
                                                                        00037800
/* +DFHAP0001 CICST1 An abend (code 0C1/AKEA) has                       00037901
    occurred at offset X'FFFFFFFF' in module SAPTHCI . */               00038001
"TRAP ADD("TrapId()")",                                                 00038101
"WTO('+DFHAP0001 *')",                                                  00038201
   Globals,                                                             00038301
  "SUP ENA NORETAIN NOLOG"                                              00038401
                                                                        00038501
/* +DFHDU0205 CICST1   A SYSTEM DUMP FOR DUMPCODE:  AP0001  , WAS       00039001
    SUPPRESSED BY THE DUMP TABLE OPTION FOR THIS DUMPCODE */            00039201
"TRAP ADD("TrapId()")",                                                 00039301
"WTO('+DFHDU0205 *')",                                                  00039401
   Globals,                                                             00039501
  "SUP ENA NORETAIN NOLOG"                                              00039601
                                                                        00039701
/* +DFHLG0777 CICSP9 463                                                00039802
    A temporary error condition occurred during MVS logger operation    00039902
    IXGWRITE  for log stream PCICS9.CICSP9.DFHLOG. MVS logger codes:    00040002
    X'00000008', X'00000865'. */                                        00040102
"TRAP ADD("TrapId()")",                                                 00040202
"WTO('+DFHLG0777 * X''00000008'', X''00000865''*')",                    00040303
   Globals,                                                             00040402
  "SUP ENA NORETAIN NOLOG"                                              00040502
                                                                        00040602
                                                                        00041002
/*%INCLUDE AO$MCFE */                                                   00050000
