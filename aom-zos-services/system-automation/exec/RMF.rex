/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021009
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021409
/*%INCLUDE AO$TRACE */                                                  00021511
/*%INCLUDE AO$ARG */                                                    00021609
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021812
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022012
activity = space(arg1 arg2)                                             00022112
                                                                        00022200
jobname = "RMF"                                                         00022305
                                                                        00022405
Select                                                                  00022512
   When activity = 'START' Then Do                                      00023012
      "OPER 'S RMF.RMF,,,(MEMBER(00))'"                                 00024000
      End                                                               00025012
                                                                        00025105
   When activity = 'START III' Then Do                                  00025212
      "OPER 'F "jobstep(jobname)",S III'"                               00025307
      End                                                               00025412
                                                                        00025505
   When activity = 'STOP' Then Do                                       00026012
      "OPER 'P "jobstep(jobname)"'"                                     00027007
      End                                                               00028012
                                                                        00028105
   When activity = 'STOP III' Then Do                                   00028212
      "OPER 'F "jobstep(jobname)",P III'"                               00028307
      End                                                               00028412
                                                                        00028505
   Otherwise                                                            00028612
/*%INCLUDE AO$EVENT */                                                  00028713
   End                                                                  00028812
Return                                                                  00028912
                                                                        00029003
/*%INCLUDE AO$ERROR */                                                  00029109
                                                                        00030003
