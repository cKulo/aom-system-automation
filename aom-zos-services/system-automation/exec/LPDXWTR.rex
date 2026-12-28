/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021004
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021404
/*%INCLUDE AO$TRACE */                                                  00021506
/*%INCLUDE AO$ARG */                                                    00021604
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021808
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022008
activity = space(arg1 arg2)                                             00022108
                                                                        00022200
Select                                                                  00022308
   When activity = 'START' Then Do                                      00023008
      "OPER 'S LPDXWTR.LPDXWTR'"                                        00024000
      End                                                               00025008
   When activity = 'STOP' Then Do                                       00026008
      "OPER 'P "jobstep('LPDXWTR')"'"                                   00027000
      End                                                               00028008
   Otherwise                                                            00028108
/*%INCLUDE AO$EVENT */                                                  00028209
   End                                                                  00028408
Return                                                                  00028508
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028704
                                                                        00028800
