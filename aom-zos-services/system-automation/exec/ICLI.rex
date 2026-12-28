/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
parse upper var arg arg1 arg2 arg3 .                                    00021600
                                                                        00021700
if arg2 = '.' then arg2 = ''                                            00021800
activity = space(arg1 arg2)                                             00021900
                                                                        00022000
select                                                                  00023300
   when activity = 'START' then do                                      00023400
      "OPER 'S "arg3"'"                                                 00023500
      end                                                               00023600
   when activity = 'STOP' then do                                       00023700
      "OPER 'P "jobstep(arg3)"'"                                        00023800
      end                                                               00024000
   otherwise                                                            00024100
   Src.Resource = arg3                                                  00024302
/*%INCLUDE AO$EVENT */                                                  00024402
   end                                                                  00024500
return                                                                  00024600
                                                                        00024700
/*%INCLUDE AO$ERROR */                                                  00024800
                                                                        00024900
