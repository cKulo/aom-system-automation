/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010800
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011000
activity = space(arg1 arg2)                                             00011100
                                                                        00011200
Select                                                                  00011300
   When activity = 'START' Then Do                                      00011400
      "OPER 'S MIMASC,,,(MIM,SUB=MSTR)'"                                00011600
      End                                                               00011800
                                                                        00011900
   When activity = 'STOP' Then Do                                       00018000
      "OPER 'P "jobstep('MIM')"'"                                       00020000
      End                                                               00030100
                                                                        00030200
   Otherwise                                                            00030700
/*%INCLUDE AO$EVENT */                                                  00030800
   End                                                                  00030900
Return                                                                  00031000
                                                                        00032000
/*%INCLUDE AO$ERROR */                                                  00033000
