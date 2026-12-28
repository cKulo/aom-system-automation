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
jobname = "EMCAGENT"                                                    00022100
                                                                        00022200
select                                                                  00022300
   when activity = 'START' then do                                      00022400
      "OPER 'S "jobname"'"                                              00022503
      end                                                               00022600
                                                                        00022700
   when activity = 'STOP' then do                                       00022800
      "OPER 'P "jobstep(jobname)"'"                                     00022900
      end                                                               00023000
                                                                        00023103
   when activity = 'STOP CANCEL' then do                                00023203
      Call ZCANCEL jobname                                              00023303
      end                                                               00023403
                                                                        00024000
   otherwise                                                            00025000
/*%INCLUDE AO$EVENT */                                                  00026002
   end                                                                  00027000
return                                                                  00028000
                                                                        00028100
/*%INCLUDE AO$ERROR */                                                  00028200
                                                                        00028300
