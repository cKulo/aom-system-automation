/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010800
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011000
activity = space(arg1 arg2)                                             00011100
                                                                        00011200
jobname = "ON3"                                                         00011300
stepname = "ON3" /*mvsvar('SYMDEF','S')*/                               00011400
                                                                        00011500
Select                                                                  00011600
   When activity = 'START' Then Do                                      00011700
      "OPER 'S "jobname"."stepname"'"                                   00011800
      End                                                               00011900
                                                                        00012000
   When activity = 'STOP' Then Do                                       00012100
      "OPER 'P "jobstep(jobname)"'"                                     00012200
      End                                                               00012300
                                                                        00012400
   Otherwise                                                            00012500
/*%INCLUDE AO$EVENT */                                                  00012600
   End                                                                  00012700
Return                                                                  00012800
                                                                        00012900
/*%INCLUDE AO$ERROR */                                                  00013000
                                                                        00014000
