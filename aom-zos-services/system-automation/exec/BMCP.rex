/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00030007
/*%Copyright All Rights Reserved.  */                                   00040000
                                                                        00050000
/*%INCLUDE AO$EXC */                                                    00060007
/*%INCLUDE AO$TRACE */                                                  00061009
/*%INCLUDE AO$ARG */                                                    00070007
                                                                        00080000
parse upper var arg arg1 arg2 .                                         00090000
                                                                        00100000
if arg2 = '.' then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00230000
jobname = "BMCP"                                                        00231004
                                                                        00232004
select                                                                  00240000
   when activity = 'START' then do                                      00250000
      "OPER 'S "jobname"'"                                              00260004
      end                                                               00270000
                                                                        00280000
   when activity = 'STOP' then do                                       00290000
      "OPER '"jobname" SHUTDOWN'"                                       00300005
/*    "OPER 'P "jobstep(jobname)"'"*/                                   00310005
      end                                                               00440000
                                                                        00441000
   when activity = 'INFO' then do                                       00441105
      "OPER '"jobname" STATUS'"                                         00441205
      end                                                               00441405
                                                                        00441505
   otherwise                                                            00442002
/*%INCLUDE AO$EVENT */                                                  00443011
   end                                                                  00460000
return                                                                  00470000
                                                                        00480000
/*%INCLUDE AO$ERROR */                                                  00490007
                                                                        00500000
