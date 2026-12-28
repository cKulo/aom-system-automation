/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021005
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021405
/*%INCLUDE AO$TRACE */                                                  00021507
/*%INCLUDE AO$ARG */                                                    00021605
                                                                        00021700
parse upper var arg arg1 arg2 .                                         00021800
                                                                        00021900
if arg2 = '.' then arg2 = ''                                            00022000
activity = space(arg1 arg2)                                             00022100
                                                                        00022200
select                                                                  00022300
   when activity = 'START' then do                                      00023000
      "OPER 'S EJES'"                                                   00024000
      end                                                               00025000
   when activity = 'STOP' then do                                       00026000
      "OPER 'P "jobstep('EJES')"'"                                      00027000
      end                                                               00028000
   otherwise                                                            00028102
/*%INCLUDE AO$EVENT */                                                  00028209
   end                                                                  00028400
return                                                                  00028500
                                                                        00028600
/*%INCLUDE AO$ERROR */                                                  00028705
                                                                        00028800
