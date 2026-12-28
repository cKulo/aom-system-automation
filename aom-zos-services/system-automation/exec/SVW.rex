/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 .                                         00090001
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110001
activity = space(arg1 arg2)                                             00120001
                                                                        00130000
jobname = "SVW"                                                         00148004
                                                                        00150000
Select                                                                  00160001
   When activity = 'START' Then Do                                      00170001
      "OPER 'S "jobname"'"                                              00180000
      End                                                               00190001
                                                                        00200000
   When activity = 'STOP' Then Do                                       00210001
      "OPER 'P "jobstep(jobname)"'"                                     00220000
      End                                                               00230001
                                                                        00240000
   Otherwise                                                            00250001
/*%INCLUDE AO$EVENT */                                                  00260002
   End                                                                  00270001
Return                                                                  00280001
                                                                        00290000
/*%INCLUDE AO$ERROR */                                                  00300000
                                                                        00310000
