/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021402
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 .                                         00021703
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021903
activity = space(arg1 arg2)                                             00022003
                                                                        00022100
Select                                                                  00022203
   When activity = 'START' Then Do                                      00023003
      "OPER 'S LWTR.LWTR'"                                              00024000
      End                                                               00025003
   When activity = 'STOP' Then Do                                       00026003
      "OPER 'P "jobstep('LWTR')"'"                                      00027000
      End                                                               00028003
   Otherwise                                                            00028103
/*%INCLUDE AO$EVENT */                                                  00028204
   End                                                                  00028303
Return                                                                  00028403
                                                                        00028500
/*%INCLUDE AO$ERROR */                                                  00028600
                                                                        00028700
