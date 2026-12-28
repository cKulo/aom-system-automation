/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.7  2008.02.25   19:01:46.598291 */              00021106
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 .                                         00021704
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021904
activity = space(arg1 arg2)                                             00022004
                                                                        00022100
Call SHARVGET "SYSTEM","SYS."                                           00022206
                                                                        00022405
Select                                                                  00022504
   When activity = 'START' Then Do                                      00022604
      "OPER 'S RRS.RRS,SUB=MSTR'"                                       00022701
      End                                                               00022804
                                                                        00022900
   When activity = 'STOP' Then Do                                       00023004
      If SYS.SYSMVS >= 'SP7.0.9' Then "OPER 'SETRRS SHUTDOWN'"          00023105
                                 Else "OPER 'SETRRS CANCEL'"            00024005
      End                                                               00028204
                                                                        00028300
   When activity = 'STOP CANCEL' Then Do                                00028405
      "OPER 'SETRRS CANCEL'"                                            00028505
      End                                                               00028605
                                                                        00028705
   Otherwise                                                            00028805
/*%INCLUDE AO$EVENT */                                                  00028905
   End                                                                  00029005
                                                                        00029105
Return                                                                  00029205
                                                                        00029305
/*%INCLUDE AO$ERROR */                                                  00029405
                                                                        00030000
