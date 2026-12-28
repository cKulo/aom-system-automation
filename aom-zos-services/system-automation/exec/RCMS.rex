/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00030007
/*%Copyright All Rights Reserved.  */                                   00040000
                                                                        00041000
/*%INCLUDE AO$EXC */                                                    00042007
/*%INCLUDE AO$TRACE */                                                  00042109
/*%INCLUDE AO$ARG */                                                    00043007
                                                                        00044000
Parse Upper Var Arg arg1 arg2 .                                         00045010
                                                                        00046000
If arg2 = '.' Then arg2 = ''                                            00047010
activity = space(arg1 arg2)                                             00048010
                                                                        00049000
jobname = "RCMS"                                                        00049103
ssid = "RCMS"                                                           00049205
                                                                        00049305
Select                                                                  00050010
   When activity = 'START' Then Do                                      00060010
      "OPER 'S "jobname"'"                                              00070003
      End                                                               00080010
                                                                        00090000
   When activity = 'STOP' Then Do                                       00100010
      "OPER '"ssid" RCM SHUTDOWN'"                                      00110005
      "OPER '"ssid" SHUTDOWN'"                                          00110105
/*    "OPER 'P "jobstep(jobname)"'"*/                                   00111005
      End                                                               00120010
                                                                        00130000
   When activity = 'INFO' Then Do                                       00131010
      "OPER '"ssid" STATUS'"                                            00132005
      End                                                               00135010
                                                                        00136005
   Otherwise                                                            00140010
/*%INCLUDE AO$EVENT */                                                  00141011
   End                                                                  00150010
Return                                                                  00160010
                                                                        00170000
/*%INCLUDE AO$ERROR */                                                  00180007
                                                                        00190000
