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
select                                                                  00022100
   when activity = 'START' then do                                      00022200
      "OPER 'S DFS'"                                                    00022300
      end                                                               00022400
   when activity = 'STOP' then do                                       00022500
      "OPER 'P "jobstep('DFS')"'"                                       00022600
      end                                                               00022700
   when activity = 'STOP CANCEL' then do                                00022800
      Call ZCANCEL 'DFS'                                                00022900
      end                                                               00023000
   otherwise                                                            00023100
/*%INCLUDE AO$EVENT */                                                  00023200
   end                                                                  00023300
return                                                                  00023400
                                                                        00023500
/*%INCLUDE AO$ERROR */                                                  00023600
                                                                        00023700
