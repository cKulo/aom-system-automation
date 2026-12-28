/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.00  2004.08.10   20:59:05.841696 */             00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
parse upper var arg arg1 arg2 .                                         00021700
                                                                        00021800
if arg2 = '.' then arg2 = ''                                            00021900
activity = space(arg1 arg2)                                             00022000
                                                                        00022100
select                                                                  00022200
   when activity = 'START' then do                                      00022300
      "OPER 'S SMFSRV'"                                                 00022400
      end                                                               00022500
   when activity = 'STOP' then do                                       00022600
      "OPER 'P "jobstep('SMFSRV')"'"                                    00022700
      end                                                               00022800
   when activity = 'STOP CANCEL' then do                                00022900
      Call ZCANCEL 'SMFSRV'                                             00023000
      end                                                               00023100
   otherwise                                                            00023200
/*%INCLUDE AO$EVENT */                                                  00023300
   end                                                                  00023400
return                                                                  00023500
                                                                        00023600
/*%INCLUDE AO$ERROR */                                                  00023700
                                                                        00023800
