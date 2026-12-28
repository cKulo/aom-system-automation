/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010207
/*%Copyright All Rights Reserved.  */                                   00010300
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010607
/*%INCLUDE AO$TRACE */                                                  00010709
/*%INCLUDE AO$ARG */                                                    00010807
                                                                        00010900
Parse Upper Var Arg arg1 arg2 .                                         00011011
                                                                        00011100
If arg2 = '.' Then arg2 = ''                                            00011211
activity = space(arg1 arg2)                                             00011311
                                                                        00011400
Select                                                                  00022011
   When activity = 'START' Then Do                                      00023011
      If ^active('LLA'),                                                00024011
      Then "OPER 'S LLA,SUB=MSTR'"                                      00025011
      Else Call INFO "LLA already active"                               00026011
      End                                                               00027011
                                                                        00027104
   When activity = 'REFRESH' Then Do                                    00028011
      If active('LLA'),                                                 00029011
      Then "OPER 'F "jobstep('LLA')",REFRESH'"                          00030011
      Else Call INFO "LLA not active"                                   00030111
      End                                                               00030211
                                                                        00030304
   When activity = 'STOP' Then Do                                       00030411
      If active('LLA'),                                                 00030511
      Then "OPER 'P "jobstep('LLA')"'"                                  00030615
      Else Call INFO "LLA is not active"                                00030711
      End                                                               00030811
                                                                        00030904
   When activity = 'INFO' Then Do                                       00031011
      "OPER 'D PROG,LNKLST'"                                            00031205
      End                                                               00031411
                                                                        00031505
   Otherwise                                                            00031611
/*%INCLUDE AO$EVENT */                                                  00031713
   End                                                                  00031912
Return                                                                  00032112
                                                                        00038712
/*%INCLUDE AO$ERROR */                                                  00050007
