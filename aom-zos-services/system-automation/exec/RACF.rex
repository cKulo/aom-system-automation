/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021005
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021405
/*%INCLUDE AO$TRACE */                                                  00021507
/*%INCLUDE AO$ARG */                                                    00021605
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021808
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022008
activity = space(arg1 arg2)                                             00022108
                                                                        00022200
crc = "."                                                               00022303
                                                                        00022403
Select                                                                  00022508
   When activity = 'START' Then Do                                      00023008
      "OPER 'S RACF,SUB=MSTR'"                                          00024000
      End                                                               00025008
   When activity = 'STOP' Then Do                                       00026008
      "OPER '"crc"STOP'"                                                00027003
      End                                                               00028008
   Otherwise                                                            00028108
/*%INCLUDE AO$EVENT */                                                  00028209
   End                                                                  00028408
Return                                                                  00028508
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028705
                                                                        00028800
