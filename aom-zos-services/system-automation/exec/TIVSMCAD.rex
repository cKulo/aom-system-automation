/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.04  2005.11.11   12:29:25.458975 */             00021104
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 .                                         00021701
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021901
activity = space(arg1 arg2)                                             00022001
                                                                        00022100
Select                                                                  00022201
   When activity = 'START' Then Do                                      00022301
      "OPER 'S TIVSMCAD'"                                               00022400
      End                                                               00022501
   When activity = 'STOP' Then Do                                       00022601
      Call ZSTOP 'TIVSMCAD STC'                                         00022803
      activity = 'EVENT STOP'                                           00022904
      End                                                               00023001
   When activity = 'STOP CANCEL' Then Do                                00023101
      Call ZCANCEL 'TIVSMCAD'                                           00023201
      End                                                               00023301
   Otherwise                                                            00023401
/*%INCLUDE AO$EVENT */                                                  00023500
   End                                                                  00023601
Return                                                                  00023701
                                                                        00023800
/*%INCLUDE AO$ERROR */                                                  00023900
                                                                        00024000
