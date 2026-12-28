/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010802
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011002
activity = space(arg1 arg2)                                             00011102
                                                                        00011200
jobname = "OMHIST"                                                      00011300
stepname = "OMHIST" /*mvsvar('SYMDEF','S')"HIST"*/                      00011402
                                                                        00011500
Select                                                                  00011602
   When activity = 'START' Then Do                                      00011702
      "OPER 'S "jobname"."stepname"'"                                   00011800
      End                                                               00011902
                                                                        00012000
   When activity = 'STOP' Then Do                                       00012102
      "OPER 'P "jobstep(jobname)"'"                                     00012200
      End                                                               00012302
                                                                        00012400
   When activity = 'STOP CANCEL' Then Do                                00012504
      "OPER 'C "jobstep(jobname)"'"                                     00012604
      End                                                               00012704
                                                                        00012804
   Otherwise                                                            00012904
/*%INCLUDE AO$EVENT */                                                  00013004
   End                                                                  00013104
Return                                                                  00013204
                                                                        00013304
/*%INCLUDE AO$ERROR */                                                  00013404
                                                                        00014000
