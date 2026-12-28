/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010803
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011003
activity = space(arg1 arg2)                                             00011103
                                                                        00011200
jobname = "OC"                                                          00011300
stepname = "OC" /*mvsvar('SYMDEF','S')*/                                00011403
                                                                        00011600
Select                                                                  00011703
   When activity = 'START' Then Do                                      00011803
      "OPER 'S "jobname"."stepname"'"                                   00011901
      End                                                               00012103
                                                                        00012200
   When activity = 'STOP' Then Do                                       00012303
      "OPER 'P "jobstep(jobname)"'"                                     00013000
      End                                                               00014003
                                                                        00015000
   Otherwise                                                            00016003
/*%INCLUDE AO$EVENT */                                                  00017004
   End                                                                  00018003
Return                                                                  00019003
                                                                        00020000
/*%INCLUDE AO$ERROR */                                                  00030000
                                                                        00040000
