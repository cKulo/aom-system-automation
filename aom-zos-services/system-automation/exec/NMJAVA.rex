/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.01  2004.08.10   21:06:33.780921 */             00021101
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 .                                         00021700
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021900
activity = space(arg1 arg2)                                             00022000
                                                                        00023000
                                                                        00023100
Select                                                                  00023200
   When activity = 'START' Then Do                                      00023300
      "OPER 'S NMJAVA'"                                                 00023401
      End                                                               00023500
   When activity = 'STOP' Then Do                                       00023600
      "OPER 'F NM,JFSTOP'"                                              00023700
      End                                                               00023800
   when activity = 'STOP CANCEL' then do                                00023901
      Call ZCANCEL 'NMJAVA'                                             00024001
      end                                                               00024101
   Otherwise                                                            00024200
/*%INCLUDE AO$EVENT */                                                  00024300
   End                                                                  00024400
Return                                                                  00024500
                                                                        00024600
/*%INCLUDE AO$ERROR */                                                  00024700
                                                                        00024800
