/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group IEF.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "IEF"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* IEF125I user - LOGGED ON - TIME=10.43.18 */                          00037001
"TRAP ADD("TrapId()")",                                                 00037100
"WTO('IEF125I *')",                                                     00037201
   Globals,                                                             00037300
  "SUP ENA NORETAIN NOLOG"                                              00037400
                                                                        00037500
/* IEF126I user - LOGGED OFF - TIME=18.58.56 */                         00037601
"TRAP ADD("TrapId()")",                                                 00037701
"WTO('IEF126I *')",                                                     00037801
   Globals,                                                             00037901
  "SUP ENA NORETAIN NOLOG"                                              00038001
                                                                        00038101
/* IEF170I 1 job  IAT6815 JOB job (JOB02387) FAILED DUE TO JCL error */ 00038201
"TRAP ADD("TrapId()")",                                                 00038401
"WTO('IEF170I *')",                                                     00038501
   Globals,                                                             00038601
  "SUP ENA NORETAIN NOLOG"                                              00038701
                                                                        00038801
/* IEF176I WTR wtrname WAITING FOR WORK, CLASS=c, DEST=dest */          00038901
"TRAP ADD("TrapId()")",                                                 00039001
"WTO('IEF176I *')",                                                     00039101
   Globals,                                                             00039201
  "SUP ENA NORETAIN NOLOG"                                              00039301
                                                                        00039401
/* IEF301I wtrname  WTR CLOSED */                                       00039501
"TRAP ADD("TrapId()")",                                                 00039601
"WTO('IEF301I *')",                                                     00039701
   Globals,                                                             00039801
  "SUP ENA NORETAIN NOLOG"                                              00039901
                                                                        00040001
/* IEF352I ADDRESS SPACE UNAVAILABLE */                                 00040101
"TRAP ADD("TrapId()")",                                                 00040201
"WTO('IEF352I *')",                                                     00040301
   Globals,                                                             00040401
  "SUP ENA NORETAIN NOLOG"                                              00040501
                                                                        00040601
/* IEF677I WARNING MESSAGE(S) FOR JOB jobname ISSUED */                 00040701
"TRAP ADD("TrapId()")",                                                 00040801
"WTO('IEF677I *')",                                                     00040901
   Globals,                                                             00041001
  "SUP ENA NORETAIN NOLOG"                                              00041101
                                                                        00041201
/* IEF695I START SMFDUMP  WITH JOBNAME SMFDUMP  IS ASSIGNED TO USER     00041301
   SMFDUMP , GROUP STCGRP */                                            00041401
"TRAP ADD("TrapId()")",                                                 00041501
"WTO('IEF695I *')",                                                     00041601
   Globals,                                                             00041701
  "SUP ENA NORETAIN NOLOG"                                              00042001
                                                                        00050001
/*%INCLUDE AO$MCFE */                                                   00170000
