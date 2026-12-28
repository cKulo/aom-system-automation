/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021000
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.2  2008.01.28   20:12:42.432192 */              00021201
                                                                        00021300
/*%INCLUDE AO$EXC */                                                    00021400
/*%INCLUDE AO$TRACE */                                                  00021500
/*%INCLUDE AO$ARG */                                                    00021600
                                                                        00021700
parse upper var arg arg1 arg2 .                                         00021800
                                                                        00021900
if arg2 = '.' then arg2 = ''                                            00022000
activity = space(arg1 arg2)                                             00022100
                                                                        00022200
select                                                                  00022300
   when activity = 'START' then do                                      00023000
      "OPER 'S OMSUBSYS'"                                               00024001
      end                                                               00025000
                                                                        00025100
   when activity = 'STOP' then do                                       00026000
      "OPER 'P "jobstep('OMSUBSYS')"'"                                  00027001
      end                                                               00028000
                                                                        00028100
   otherwise                                                            00028200
/*%INCLUDE AO$EVENT */                                                  00028300
   end                                                                  00028500
return                                                                  00028600
                                                                        00028700
/*%INCLUDE AO$ERROR */                                                  00028800
                                                                        00028900
