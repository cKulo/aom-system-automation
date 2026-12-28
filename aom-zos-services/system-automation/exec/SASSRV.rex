/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00003003
/*%Copyright All Rights Reserved.  */                                   00004000
                                                                        00005000
/*%INCLUDE AO$EXC */                                                    00006003
/*%INCLUDE AO$TRACE */                                                  00006105
/*%INCLUDE AO$ARG */                                                    00007003
                                                                        00008000
Parse Upper Var Arg arg1 arg2 n .                                       00009006
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009206
activity = space(arg1 arg2)                                             00009306
                                                                        00009400
jobname = "SASSRV"n                                                     00009501
                                                                        00009600
Select                                                                  00009706
   When activity = 'START' Then Do                                      00009806
      "OPER 'S "jobname"'"                                              00009900
      End                                                               00010006
                                                                        00020000
   When activity = 'STOP' Then Do                                       00030006
      "OPER 'S SASSTOP,SERVER="n"'"                                     00040001
      End                                                               00050006
                                                                        00060000
   Otherwise                                                            00070006
   Src.Resource = n                                                     00071008
/*%INCLUDE AO$EVENT */                                                  00080007
   End                                                                  00090006
Return                                                                  00100006
                                                                        00110000
/*%INCLUDE AO$ERROR */                                                  00120003
                                                                        00130000
