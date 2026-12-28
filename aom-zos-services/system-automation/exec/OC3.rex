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
jobname = "OC3"                                                         00011300
stepname = "OC3" /*mvsvar('SYMDEF','S')*/                               00011400
                                                                        00011600
Select                                                                  00011700
   When activity = 'START' Then Do                                      00011800
      "OPER 'S "jobname"."stepname"'"                                   00011900
      End                                                               00012100
                                                                        00012200
   When activity = 'STOP' Then Do                                       00012300
      "OPER 'P "jobstep(jobname)"'"                                     00013000
      End                                                               00014000
                                                                        00015000
   Otherwise                                                            00016000
/*%INCLUDE AO$EVENT */                                                  00017000
   End                                                                  00018000
Return                                                                  00019000
                                                                        00020000
/*%INCLUDE AO$ERROR */                                                  00030000
                                                                        00040000
