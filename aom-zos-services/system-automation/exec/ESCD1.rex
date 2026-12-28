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
select                                                                  00023000
   when activity = 'START' then do                                      00023100
      "OPER 'V TCPIP,TCPIP,START,ESCD1'"                                00023205
      end                                                               00023300
   when activity = 'START ONLINE' then do                               00023400
      "OPER 'V 190-191,ONLINE'"                                         00023501
      "OPER 'V TCPIP,TCPIP,START,ESCD1'"                                00023605
      end                                                               00023700
   when activity = 'STOP' then do                                       00023800
      "OPER 'V TCPIP,TCPIP,STOP,ESCD1'"                                 00023905
      end                                                               00024000
   otherwise                                                            00024100
/*%INCLUDE AO$EVENT */                                                  00024204
   end                                                                  00024300
return                                                                  00024400
                                                                        00024500
/*%INCLUDE AO$ERROR */                                                  00024600
                                                                        00024700
