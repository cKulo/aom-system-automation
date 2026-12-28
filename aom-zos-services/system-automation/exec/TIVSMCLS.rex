/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.03  2005.11.11   12:35:39.382242 */             00021103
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
      "OPER 'S TIVSMCLS'"                                               00022400
      end                                                               00022500
   when activity = 'STOP' then do                                       00022600
      Call ZSTOP 'TIVSMCLS STC'                                         00022703
      end                                                               00022800
   when activity = 'STOP CANCEL' then do                                00022901
      Call ZCANCEL 'TIVSMCLS'                                           00023001
      end                                                               00023101
   otherwise                                                            00023201
/*%INCLUDE AO$EVENT */                                                  00023302
   end                                                                  00023401
return                                                                  00024000
                                                                        00025000
/*%INCLUDE AO$ERROR */                                                  00026000
                                                                        00027000
