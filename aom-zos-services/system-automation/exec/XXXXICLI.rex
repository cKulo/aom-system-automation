/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 arg3 .                                    00021602
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021802
activity = space(arg1 arg2)                                             00021902
                                                                        00022000
Select                                                                  00023002
   When activity = 'START' Then Do                                      00023102
      "OPER 'S "arg3"'"                                                 00023200
      End                                                               00023302
   When activity = 'STOP' Then Do                                       00023402
      "OPER 'P "jobstep(arg3)"'"                                        00023500
      End                                                               00023602
   When activity = 'STOP CANCEL' Then Do                                00023703
      Call ZCANCEL arg3                                                 00023803
      End                                                               00023903
   Otherwise                                                            00024003
   Src.Resource = arg3                                                  00024105
/*%INCLUDE AO$EVENT */                                                  00024204
   End                                                                  00024303
Return                                                                  00024403
                                                                        00024503
/*%INCLUDE AO$ERROR */                                                  00024603
                                                                        00024703
