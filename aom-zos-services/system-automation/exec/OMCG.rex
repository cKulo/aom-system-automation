/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.1  2006.05.24   14:29:05.011760 */              00010300
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010500
/*%INCLUDE AO$TRACE */                                                  00010600
/*%INCLUDE AO$ARG */                                                    00010700
                                                                        00010800
Parse Upper Var Arg arg1 arg2 .                                         00010900
                                                                        00011000
If arg2 = '.' Then arg2 = ''                                            00011100
activity = space(arg1 arg2)                                             00011200
                                                                        00011300
jobname = "OMCG"                                                        00011400
stepname = "OMCG" /*mvsvar('SYMDEF','S')"HIST"*/                        00011500
                                                                        00011600
Select                                                                  00011700
   When activity = 'START' Then Do                                      00011800
      "OPER 'S "jobname"."stepname"'"                                   00011900
      End                                                               00012000
                                                                        00012100
   When activity = 'STOP' Then Do                                       00012200
      "OPER 'P "jobstep(jobname)"'"                                     00012300
      End                                                               00012400
                                                                        00012500
   When activity = 'STOP CANCEL' Then Do                                00012600
      "OPER 'C "jobstep(jobname)"'"                                     00012700
      End                                                               00012800
                                                                        00012900
   Otherwise                                                            00013000
/*%INCLUDE AO$EVENT */                                                  00013100
   End                                                                  00013200
Return                                                                  00013300
                                                                        00013400
/*%INCLUDE AO$ERROR */                                                  00013500
                                                                        00013600
