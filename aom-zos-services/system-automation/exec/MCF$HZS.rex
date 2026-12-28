/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.3  2006.10.04   10:36:20.605651 */              00040002
/*                                                                      00050000
                                                                        00060000
   Build Traps for group HEALTHCK.                                      00070000
                                                                        00080000
*/                                                                      00090000
                                                                        00100000
GrpName   = "HEALTHCK"                                                  00110000
GrpStart  = "00:00:00"                                                  00120000
GrpStop   = "24:00:00"                                                  00130000
GrpSystem = "*"                                                         00140000
                                                                        00150000
/*%INCLUDE AO$MCFB */                                                   00160002
                                                                        01210000
Globals = "JOBNAME(HZS) JOBTYPE(STC)"                                   01220001
                                                                        01290000
"TRAP ADD("TrapId()")",                                                 01300000
"WTO('*')",                                                             01310000
   Globals,                                                             01320000
  "SUP ENA NORETAIN NOLOG"                                              01330000
                                                                        01340000
                                                                        01350000
/*%INCLUDE AO$MCFE */                                                   01360002
