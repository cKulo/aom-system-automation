/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.1  2006.07.19   00:29:12.819163 */              00010300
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
jobname = "O25"                                                         00011400
stepname = "O25" /*mvsvar('SYMDEF','S')*/                               00011500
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
   Otherwise                                                            00012600
/*%INCLUDE AO$EVENT */                                                  00012700
   End                                                                  00012800
Return                                                                  00012900
                                                                        00013000
/*%INCLUDE AO$ERROR */                                                  00013100
                                                                        00014000
