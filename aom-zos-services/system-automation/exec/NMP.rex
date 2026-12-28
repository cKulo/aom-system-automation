/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021004
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021404
/*%INCLUDE AO$TRACE */                                                  00021506
/*%INCLUDE AO$ARG */                                                    00021604
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021807
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022007
activity = space(arg1 arg2)                                             00022107
                                                                        00022200
Select                                                                  00022307
   When activity = 'START' Then Do                                      00023007
      "OPER 'S NMP'"                                                    00024000
      End                                                               00025007
   When activity = 'STOP' Then Do                                       00026007
      "OPER 'F "jobstep('NMP')",FSTOP'"                                 00027000
      End                                                               00028007
   Otherwise                                                            00028107
/*%INCLUDE AO$EVENT */                                                  00028208
   End                                                                  00028407
Return                                                                  00028507
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028704
                                                                        00028800
