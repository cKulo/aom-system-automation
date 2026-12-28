/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010801
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011001
activity = space(arg1 arg2)                                             00011101
                                                                        00011200
jobname = "OVW" /*mvsvar('SYMDEF','S')*/                                00011301
                                                                        00011400
Select                                                                  00011501
   When activity = 'START' Then Do                                      00011601
      "OPER 'S "jobname"'"                                              00011700
      End                                                               00011801
                                                                        00011900
   When activity = 'STOP' Then Do                                       00012001
      "OPER 'P "jobstep(jobname)"'"                                     00013000
      End                                                               00014001
                                                                        00015000
   Otherwise                                                            00016001
/*%INCLUDE AO$EVENT */                                                  00017002
   End                                                                  00018001
Return                                                                  00019001
                                                                        00020000
/*%INCLUDE AO$ERROR */                                                  00030000
                                                                        00040000
