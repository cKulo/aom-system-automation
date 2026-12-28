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
      "OPER 'S CSUBSYS'"                                                00024000
      end                                                               00025000
                                                                        00025103
   when activity = 'STOP' then do                                       00026000
      "OPER 'P "jobstep('CSUBSYS')"'"                                   00027000
      end                                                               00028000
                                                                        00028103
   otherwise                                                            00028202
/*%INCLUDE AO$EVENT */                                                  00028309
   end                                                                  00028500
return                                                                  00028600
                                                                        00028700
/*%INCLUDE AO$ERROR */                                                  00028805
                                                                        00028900
