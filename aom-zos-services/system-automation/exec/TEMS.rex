/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.2  2008.02.25   20:49:48.116211 */              00010301
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010500
/*%INCLUDE AO$TRACE */                                                  00010600
/*%INCLUDE AO$ARG */                                                    00010700
                                                                        00010800
parse upper var arg arg1 arg2 .                                         00010900
                                                                        00011000
if arg2 = '.' then arg2 = ''                                            00011100
activity = space(arg1 arg2)                                             00011200
                                                                        00011300
jobname = "TEMS"                                                        00011400
stepname = "TEMS" /*MVSVAR('SYMDEF','S')*/                              00011500
                                                                        00011600
select                                                                  00011700
   when activity = 'START' then do                                      00011800
      "OPER 'S "jobname"."stepname"'"                                   00011900
      end                                                               00012000
                                                                        00012100
   when activity = 'STOP' then do                                       00012200
      "OPER 'P "jobstep(jobname)"'"                                     00012300
/*    "WAIT SECONDS(2)"                                                 00012401
      "OPER 'P "jobstep(jobname)"'"*/                                   00012501
      end                                                               00012600
                                                                        00012700
   otherwise                                                            00012800
/*%INCLUDE AO$EVENT */                                                  00012900
   end                                                                  00013000
return                                                                  00014000
                                                                        00015000
/*%INCLUDE AO$ERROR */                                                  00016000
                                                                        00017000
