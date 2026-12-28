/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Handle WTO messages from applicatopn programs                        00033000
                                                                        00033100
*/                                                                      00033200
                                                                        00033300
   GrpName   = "PGMS"                                                   00033400
   GrpStart  = "00:00:00"                                               00033500
   GrpStop   = "24:00:00"                                               00033600
   GrpSystem = "*"                                                      00033700
                                                                        00033800
/*%INCLUDE AO$MCFB */                                                   00033900
                                                                        00034000
                                                                        00037000
/* +.... */                                                             00038200
"TRAP ADD("TrapID()")",                                                 00038300
"WTO('+*') JOBNAME(*) JOBTYPE(JOB) ROUT(2) DESC(3)",                    00038400
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(6) NOHCOPY"               00038700
                                                                        00046000
"TRAP ADD("TrapID()")",                                                 00046201
"WTO('*') JOBNAME(RACRESU)",                                            00046301
  "ENA NORETAIN NOLOG ADDROUT(8)"                                       00046401
                                                                        00046601
/*%INCLUDE AO$MCFE */                                                   00049000
