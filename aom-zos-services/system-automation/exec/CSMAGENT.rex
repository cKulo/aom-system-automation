/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
parse upper var arg arg1 arg2 .                                         00021600
                                                                        00021700
if arg2 = '.' then arg2 = ''                                            00021800
activity = space(arg1 arg2)                                             00021900
                                                                        00022000
jobname = "CSMAGENT"                                                    00022100
                                                                        00022200
select                                                                  00022300
   when activity = 'START' then do                                      00022400
      "OPER 'S "jobname"'"                                              00022500
      end                                                               00022600
                                                                        00022700
   when activity = 'STOP' then do                                       00022800
      "OPER 'F "jobstep(jobname)",SHUTDOWN EOD'"                        00022900
      end                                                               00023000
                                                                        00023100
   when activity = 'STOP CANCEL' then do                                00023200
      Call ZCANCEL jobname                                              00023300
      end                                                               00023400
                                                                        00023500
   otherwise                                                            00023600
/*%INCLUDE AO$EVENT */                                                  00023700
   end                                                                  00023800
return                                                                  00023900
                                                                        00024000
/*%INCLUDE AO$ERROR */                                                  00025000
                                                                        00026000
