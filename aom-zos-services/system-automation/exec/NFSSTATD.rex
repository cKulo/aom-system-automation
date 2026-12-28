/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 .                                         00021601
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021801
activity = space(arg1 arg2)                                             00021901
                                                                        00022000
Select                                                                  00022101
   When activity = 'START' Then Do                                      00022201
      "OPER 'S NFSSTATD'"                                               00022300
      End                                                               00022401
   When activity = 'STOP' Then Do                                       00022501
      "OPER 'P "jobstep('NFSSTATD')"'"                                  00022604
      End                                                               00022701
   when activity = 'STOP CANCEL' then do                                00022803
      Call ZCANCEL 'NFSSTATD'                                           00022903
      end                                                               00023003
   Otherwise                                                            00023101
/*%INCLUDE AO$EVENT */                                                  00023202
   End                                                                  00023301
Return                                                                  00024001
                                                                        00025000
/*%INCLUDE AO$ERROR */                                                  00026000
                                                                        00027000
