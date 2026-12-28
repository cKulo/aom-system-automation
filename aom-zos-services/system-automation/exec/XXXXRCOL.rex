/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 arg3 .                                    00021604
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021804
activity = space(arg1 arg2)                                             00021904
                                                                        00022000
Select                                                                  00023004
   When activity = 'START' Then Do                                      00023104
      "OPER 'S "arg3"RCOL'"                                             00023200
      End                                                               00023304
   When activity = 'STOP' Then Do                                       00023404
      Call ZCANCEL arg3'RCOL'                                           00023504
      End                                                               00024604
   Otherwise                                                            00024704
   Src.Resource = arg3'RCOL'                                            00024806
/*%INCLUDE AO$EVENT */                                                  00024906
   End                                                                  00025004
Return                                                                  00025104
                                                                        00025200
/*%INCLUDE AO$ERROR */                                                  00025300
                                                                        00026000
