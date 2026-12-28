/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010203
/*%Copyright All Rights Reserved.  */                                   00010300
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010603
/*%INCLUDE AO$TRACE */                                                  00010705
/*%INCLUDE AO$ARG */                                                    00010803
                                                                        00010900
Parse Upper Var Arg arg1 arg2 .                                         00011006
                                                                        00011100
If arg2 = '.' Then arg2 = ''                                            00011206
activity = space(arg1 arg2)                                             00011306
                                                                        00011400
jobname = "OVA" /*mvsvar('SYMDEF','S')*/                                00011506
                                                                        00011600
Select                                                                  00011706
   When activity = 'START' Then Do                                      00011806
      "OPER 'S "jobname"'"                                              00011900
      End                                                               00012006
                                                                        00012100
   When activity = 'STOP' Then Do                                       00012206
      "OPER 'P "jobstep(jobname)"'"                                     00013000
      End                                                               00014006
                                                                        00015000
   Otherwise                                                            00016006
/*%INCLUDE AO$EVENT */                                                  00017007
   End                                                                  00018006
Return                                                                  00019006
                                                                        00020000
/*%INCLUDE AO$ERROR */                                                  00030003
                                                                        00040000
