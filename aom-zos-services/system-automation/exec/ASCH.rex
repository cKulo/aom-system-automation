/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00012010
/*%Copyright All Rights Reserved.  */                                   00013000
                                                                        00014000
/*%INCLUDE AO$EXC */                                                    00015211
/*%INCLUDE AO$TRACE */                                                  00015313
/*%INCLUDE AO$ARG */                                                    00016011
                                                                        00017000
parse upper var arg arg1 arg2 .                                         00018000
                                                                        00019000
if arg2 = '.' then arg2 = ''                                            00019100
activity = space(arg1 arg2)                                             00019200
                                                                        00019300
select                                                                  00022000
   when activity = 'START' then do                                      00023000
      "OPER 'S ASCH,SUB=MSTR,ASCH=&&S.0'"                               00024004
      end                                                               00025000
   when activity = 'STOP' then do                                       00026000
      "OPER 'C "jobstep('ASCH')"'"                                      00027000
      end                                                               00028000
   when activity = 'INFO' then do                                       00028105
      "OPER 'D ASCH,ALL'"                                               00028205
      end                                                               00028305
   when activity = 'INFO SUMMARY' then do                               00028405
      "OPER 'D ASCH,SUMMARY'"                                           00028505
      end                                                               00028605
   when activity = 'INFO LIST' then do                                  00028705
      "OPER 'D ASCH,LIST'"                                              00028805
      end                                                               00028905
   when activity = 'INFO ALL' then do                                   00029005
      "OPER 'D ASCH,ALL'"                                               00029105
      end                                                               00029205
   otherwise                                                            00029305
/*%INCLUDE AO$EVENT */                                                  00029415
   end                                                                  00029505
return                                                                  00029605
                                                                        00029705
/*%INCLUDE AO$ERROR */                                                  00029811
                                                                        00030005
