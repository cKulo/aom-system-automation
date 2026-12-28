/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021003
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021403
/*%INCLUDE AO$TRACE */                                                  00021505
/*%INCLUDE AO$ARG */                                                    00021603
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021807
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022007
activity = space(arg1 arg2)                                             00022107
                                                                        00022200
jobname = "NMSSI"                                                       00023111
                                                                        00023401
Select                                                                  00023507
   When activity = 'START' Then Do                                      00023607
      "OPER 'S "jobname"'"                                              00023710
      End                                                               00023807
                                                                        00023901
   When activity = 'STOP' Then Do                                       00024007
      "OPER 'F "jobstep(jobname)",SSI STOP'"                            00024101
      End                                                               00024207
                                                                        00024301
   Otherwise                                                            00024407
/*%INCLUDE AO$EVENT */                                                  00024508
   End                                                                  00024607
Return                                                                  00024707
                                                                        00025000
/*%INCLUDE AO$ERROR */                                                  00026003
                                                                        00027000
