/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.4  2007.04.18   14:38:53.780796 */              00021103
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 .                                         00021700
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021900
activity = space(arg1 arg2)                                             00022000
                                                                        00022100
Select                                                                  00023203
/*%INCLUDE AO$HELP */                                                   00023303
   When activity = 'START' Then Do                                      00023403
      "OPER 'S OPLOGAC'"                                                00023503
      End                                                               00024503
                                                                        00024603
   When activity = 'START SUCCESS' Then Do                              00024703
      "OPER 'RCF STOP OPLOGAC'"                                         00024803
      End                                                               00025203
                                                                        00025303
   When activity = 'STOP' Then Do                                       00026403
      activity = 'EVENT STOP'                                           00026703
      End                                                               00026803
                                                                        00026903
   Otherwise                                                            00027003
/*%INCLUDE AO$EVENT */                                                  00027103
   End                                                                  00027203
/*%INCLUDE AO$INFO */                                                   00027303
Return                                                                  00027400
                                                                        00027500
/*%INCLUDE AO$ERROR */                                                  00027600
                                                                        00028000
