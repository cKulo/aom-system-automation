/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 .                                         00021602
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021802
activity = space(arg1 arg2)                                             00021902
                                                                        00022000
Select                                                                  00022102
   When activity = 'START' Then Do                                      00022202
      "OPER 'S PTXMAN'"                                                 00022301
      End                                                               00022402
   When activity = 'STOP' Then Do                                       00022502
      "OPER 'P "jobstep('PTXMAN')"'"                                    00022602
      End                                                               00022702
   When activity = 'STOP CANCEL' Then Do                                00022802
      Call ZCANCEL 'PTXMAN'                                             00022902
      End                                                               00023002
   Otherwise                                                            00023102
/*%INCLUDE AO$EVENT */                                                  00023200
   End                                                                  00023302
Return                                                                  00023402
                                                                        00023500
/*%INCLUDE AO$ERROR */                                                  00023600
                                                                        00023700
