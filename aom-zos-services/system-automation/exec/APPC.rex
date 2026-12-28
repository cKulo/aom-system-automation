/* Rexx */                                                              00011000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00013007
/*%Copyright All Rights Reserved.  */                                   00014000
                                                                        00015000
/*%INCLUDE AO$EXC */                                                    00016007
/*%INCLUDE AO$TRACE */                                                  00016109
/*%INCLUDE AO$ARG */                                                    00017007
                                                                        00018000
parse upper var arg arg1 arg2 .                                         00019000
                                                                        00019100
if arg2 = '.' then arg2 = ''                                            00019200
activity = space(arg1 arg2)                                             00019300
                                                                        00019400
select                                                                  00022000
   when activity = 'START' then do                                      00023000
      "OPER 'S APPC,SUB=MSTR,APPC=&&S.0'"                               00024004
      end                                                               00025000
   When activity = 'START SUCCESS' Then Do                              00025112
      call AOM$AOM 'START APPC'                                         00025212
      End                                                               00025312
   when activity = 'STOP' then do                                       00026000
      "OPER 'C "jobstep('APPC')"'"                                      00027000
      end                                                               00028000
   when activity = 'INFO' then do                                       00028105
      "OPER 'D APPC,TP,ALL'"                                            00028205
      "OPER 'D APPC,SERVER,ALL'"                                        00028305
      "OPER 'D APPC,LU,ALL'"                                            00028405
      end                                                               00028505
   when activity = 'INFO TP' then do                                    00028605
      "OPER 'D APPC,TP,ALL'"                                            00028705
      end                                                               00029005
   when activity = 'INFO SERVER' then do                                00029105
      "OPER 'D APPC,SERVER,ALL'"                                        00029305
      end                                                               00029505
   when activity = 'INFO LU' then do                                    00029605
      "OPER 'D APPC,LU,ALL'"                                            00029905
      end                                                               00030005
   otherwise                                                            00030105
/*%INCLUDE AO$EVENT */                                                  00030211
   end                                                                  00030405
return                                                                  00030505
                                                                        00030605
/*%INCLUDE AO$ERROR */                                                  00031007
                                                                        00040005
