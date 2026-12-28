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
jobname = "RMF"                                                         00022100
stepname = jobstep("RMF")                                               00022200
                                                                        00022300
Select                                                                  00022401
   When activity = 'START' Then Do                                      00022901
      "OPER 'F "stepname",S III'"                                       00023000
      End                                                               00023101
                                                                        00024000
   When activity = 'STOP' Then Do                                       00028101
      "OPER 'F "stepname",P III'"                                       00028200
      End                                                               00028401
                                                                        00028500
   Otherwise                                                            00028601
/*%INCLUDE AO$EVENT */                                                  00028702
   End                                                                  00028801
Return                                                                  00028901
                                                                        00029000
/*%INCLUDE AO$ERROR */                                                  00029100
                                                                        00030000
