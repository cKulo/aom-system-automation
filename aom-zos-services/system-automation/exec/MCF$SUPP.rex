/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*                                                                      00031001
                                                                        00032001
   Build Traps for group SUPPRESS                                       00033001
                                                                        00034001
*/                                                                      00035001
                                                                        00036001
GrpName   = "SUPRESS"                                                   00037001
GrpStart  = "19:00:00"                                                  00038001
GrpStop   = "24:00:00"                                                  00038101
GrpSystem = "*"                                                         00038201
                                                                        00038301
/*%INCLUDE AO$MCFB */                                                   00038401
                                                                        00038501
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038601
                                                                        00038701
/*    IST663I CDINIT REQUEST TO HOSTAUAP FAILED, SENSE=08570003 */      00038801
/*    IST663I CDINIT REQUEST FROM HOSTAUAT FAILED, SENSE=08570003 */    00038902
"TRAP ADD("TrapId()")",                                                 00039002
"WTO('IST663I CDINIT REQUEST * FAILED, SENSE=08570003*')",              00039102
   Globals,                                                             00039202
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00039302
                                                                        00039402
                                                                        00040001
/*%INCLUDE AO$MCFE */                                                   00050001
