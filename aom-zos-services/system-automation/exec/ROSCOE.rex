/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021005
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.11  2004.10.12   09:12:03.468374 */             00021211
                                                                        00021300
/*%INCLUDE AO$EXC */                                                    00021405
/*%INCLUDE AO$TRACE */                                                  00021507
/*%INCLUDE AO$ARG */                                                    00021605
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021808
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022008
activity = space(arg1 arg2)                                             00022108
                                                                        00022200
jobname = "ROSCOE"                                                      00022303
                                                                        00022403
Select                                                                  00022508
   When activity = 'START' Then Do                                      00023008
      "OPER 'S "jobname"'"                                              00024003
      End                                                               00025008
                                                                        00025103
   When activity = 'STOP' Then Do                                       00026008
/*    "OPER 'F "jobstep(jobname)",SHUTDOWN NOW'"*/                      00027010
      "OPER 'F ROSCOE.ROSCOE,SHUTDOWN NOW'"                             00027111
      End                                                               00028008
                                                                        00028103
   Otherwise                                                            00028208
/*%INCLUDE AO$EVENT */                                                  00028309
   End                                                                  00028408
Return                                                                  00028508
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028705
                                                                        00028800
