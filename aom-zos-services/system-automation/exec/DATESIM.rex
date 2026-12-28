/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
parse upper var arg arg1 arg2 .                                         00010800
                                                                        00010900
if arg2 = '.' then arg2 = ''                                            00011000
activity = space(arg1 arg2)                                             00011100
                                                                        00011200
jobname = "DATESIM"                                                     00011300
                                                                        00011500
select                                                                  00011600
   when activity = 'START' then do                                      00011700
      "OPER 'S "jobname"'"                                              00011800
      end                                                               00011900
                                                                        00012000
   when activity = 'STOP' then do                                       00012100
      "OPER 'P "jobstep(jobname)"'"                                     00012200
      end                                                               00012300
                                                                        00012400
   otherwise                                                            00012500
/*%INCLUDE AO$EVENT */                                                  00012602
   end                                                                  00012700
return                                                                  00012800
                                                                        00012900
/*%INCLUDE AO$ERROR */                                                  00013000
                                                                        00014000
