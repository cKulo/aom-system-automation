/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00003007
/*%Copyright All Rights Reserved.  */                                   00004000
                                                                        00005000
/*%INCLUDE AO$EXC */                                                    00006007
/*%INCLUDE AO$TRACE */                                                  00006109
/*%INCLUDE AO$ARG */                                                    00007007
                                                                        00008000
parse upper var arg arg1 arg2 ssnm .                                    00009000
                                                                        00009100
if arg2 = '.' then arg2 = ''                                            00009200
activity = space(arg1 arg2)                                             00009300
                                                                        00009400
jobname = 'BCSS'ssnm                                                    00041004
                                                                        00043000
select                                                                  00050000
   when activity = 'START' then do                                      00060000
      "OPER 'S "jobname"'"                                              00070004
      end                                                               00080000
                                                                        00090000
   when activity = 'STOP' then do                                       00100000
      "OPER '"ssnm" SHUTDOWN'"                                          00101005
/*    "OPER 'P "jobstep(jobname)"'"*/                                   00110005
      end                                                               00120000
                                                                        00130000
   when activity = 'INFO' then do                                       00131005
      "OPER '"ssnm" STATUS'"                                            00132005
      end                                                               00133005
                                                                        00134005
   otherwise                                                            00140002
/*%INCLUDE AO$EVENT */                                                  00141011
   end                                                                  00150000
return                                                                  00160000
                                                                        00170000
/*%INCLUDE AO$ERROR */                                                  00180007
                                                                        00190000
