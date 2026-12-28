/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021002
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.08  2005.07.28   10:19:00.629144 */             00021208
                                                                        00021300
/*%INCLUDE AO$EXC */                                                    00021402
/*%INCLUDE AO$TRACE */                                                  00021504
/*%INCLUDE AO$ARG */                                                    00021602
                                                                        00021700
Parse Upper Var Arg arg1 arg2 node ops                                  00021808
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022005
activity = space(arg1 arg2)                                             00022105
If length(ops) > 0 Then ops = ','ops                                    00022208
                                                                        00022300
Src.Resource = node                                                     00022407
Select                                                                  00022505
   When activity = 'START' Then Do                                      00022605
      "OPER 'V NET,ACT,ID="node !! ops"'"                               00022708
      End                                                               00022805
                                                                        00022900
   When activity = 'STOP' Then Do                                       00023005
      "OPER 'V NET,INACT,ID="node !! ops"'"                             00023108
      End                                                               00023205
                                                                        00023300
   When activity = 'STOP I' Then Do                                     00023405
      "OPER 'V NET,INACT,I,ID="node"'"                                  00023500
      End                                                               00023605
                                                                        00023700
   When activity = 'STOP F' Then Do                                     00023805
      "OPER 'V NET,INACT,F,ID="node"'"                                  00023900
      End                                                               00024005
                                                                        00024100
   Otherwise                                                            00024205
/*%INCLUDE AO$EVENT */                                                  00024306
   End                                                                  00025005
Return                                                                  00026005
                                                                        00027000
/*%INCLUDE AO$ERROR */                                                  00028002
                                                                        00029000
