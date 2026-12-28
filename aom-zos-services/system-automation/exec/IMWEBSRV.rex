/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021003
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021403
/*%INCLUDE AO$TRACE */                                                  00021505
/*%INCLUDE AO$ARG */                                                    00021603
                                                                        00021700
parse upper var arg arg1 arg2 .                                         00021800
                                                                        00021900
if arg2 = '.' then arg2 = ''                                            00022000
activity = space(arg1 arg2)                                             00022100
                                                                        00022200
jobname = "IMWEBSRV"                                                    00022301
                                                                        00022401
select                                                                  00022500
   when activity = 'START' then do                                      00022600
      "OPER 'S "jobname"'"                                              00022701
      end                                                               00022800
   when activity = 'STOP' then do                                       00022900
      "OPER 'P "jobstep(jobname)"'"                                     00023001
      end                                                               00023100
   otherwise                                                            00023200
/*%INCLUDE AO$EVENT */                                                  00023307
   end                                                                  00023400
return                                                                  00024000
                                                                        00025000
/*%INCLUDE AO$ERROR */                                                  00026003
                                                                        00027000
