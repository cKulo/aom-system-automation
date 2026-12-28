/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.01  2004.08.11   15:29:41.346447 */             00030101
/*                                                                      00031000
                                                                        00032000
   Build Traps for group RACF.                                          00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "RACF"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* ICH408I USER(uuuuuuuu) GROUP(gggggggg) NAME(nnnnn ) ... */           00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('ICH408I *')",                                                     00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/* ICH70001I user  LAST ACCESS AT 05:03:21 ON FRIDAY, MARCH 7, 2003 */  00037700
"TRAP ADD("TrapId()")",                                                 00037800
"WTO('ICH70001I *')",                                                   00037900
   Globals,                                                             00038000
  "SUP ENA NORETAIN NOLOG"                                              00039000
                                                                        00040000
/* IRR010I  USERID CA7      IS ASSIGNED TO THIS JOB. */                 00050001
"TRAP ADD("TrapId()")",                                                 00060001
"WTO('IRR010I *')",                                                     00070001
   Globals,                                                             00080001
  "SUP ENA NORETAIN NOLOG"                                              00090001
                                                                        00100001
/* IRR012I  VERIFICATION FAILED. USER PROFILE NOT FOUND. */             00110001
"TRAP ADD("TrapId()")",                                                 00120001
"WTO('IRR012I *')",                                                     00130001
   Globals,                                                             00140001
  "SUP ENA NORETAIN NOLOG"                                              00150001
                                                                        00160001
/* IRR013I  VERIFICATION FAILED. INVALID PASSWORD GIVEN. */             00161001
"TRAP ADD("TrapId()")",                                                 00162001
"WTO('IRR013I *')",                                                     00162101
   Globals,                                                             00162201
  "SUP ENA NORETAIN NOLOG"                                              00162301
                                                                        00162401
/*%INCLUDE AO$MCFE */                                                   00163000
