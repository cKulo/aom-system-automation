/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 .                                         00090000
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
Select                                                                  00140000
   When activity = 'START' Then Do                                      00150000
      "OPER 'S UC4'"                                                    00160000
      End                                                               00170000
                                                                        00180000
   When activity = 'STOP' Then Do                                       00190000
      "OPER 'F "jobstep('UC4')",END'"                                   00200003
      End                                                               00210000
                                                                        00220000
   When activity = 'STOP CANCEL' Then Do                                00221002
      Call ZCANCEL 'UC4'                                                00221102
      End                                                               00223002
                                                                        00224002
   Otherwise                                                            00230000
/*%INCLUDE AO$EVENT */                                                  00240001
   End                                                                  00250000
Return                                                                  00260000
                                                                        00270000
/*%INCLUDE AO$ERROR */                                                  00280000
                                                                        00290000
