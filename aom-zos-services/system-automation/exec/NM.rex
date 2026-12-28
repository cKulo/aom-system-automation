/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 .                                         00021604
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021804
activity = space(arg1 arg2)                                             00021904
                                                                        00022000
jobname = "NM"                                                          00022808
                                                                        00023100
Select                                                                  00023204
   When activity = 'START' Then Do                                      00023304
      "OPER 'S "jobname"'"                                              00023407
      End                                                               00023504
   When activity = 'STOP' Then Do                                       00023604
      "OPER 'F "jobstep(jobname)",FSTOP'"                               00023700
      End                                                               00023804
   Otherwise                                                            00023904
/*%INCLUDE AO$EVENT */                                                  00024005
   End                                                                  00024104
Return                                                                  00024204
                                                                        00024300
/*%INCLUDE AO$ERROR */                                                  00024400
                                                                        00025000
