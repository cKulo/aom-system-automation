/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021005
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021405
/*%INCLUDE AO$TRACE */                                                  00021508
/*%INCLUDE AO$ARG */                                                    00021605
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021809
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022009
activity = space(arg1 arg2)                                             00022109
                                                                        00022200
Select                                                                  00022309
   When activity = 'START' Then Do                                      00023009
      "OPER 'S VLF,SUB=MSTR,NN=01'"                                     00024000
      End                                                               00025009
                                                                        00025103
   When activity = 'STOP' Then Do                                       00026009
      "OPER 'P "jobstep('VLF')"'"                                       00027000
      End                                                               00028009
                                                                        00028103
   Otherwise                                                            00028209
/*%INCLUDE AO$EVENT */                                                  00028310
   End                                                                  00028409
Return                                                                  00028509
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028705
                                                                        00028800
