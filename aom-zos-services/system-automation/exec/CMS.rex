/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.05  2004.11.02   19:15:34.987424 */             00010305
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010900
/*%INCLUDE AO$TRACE */                                                  00011000
/*%INCLUDE AO$ARG */                                                    00011100
                                                                        00011200
parse upper var arg arg1 arg2 .                                         00011300
                                                                        00011400
if arg2 = '.' then arg2 = ''                                            00011500
activity = space(arg1 arg2)                                             00011600
                                                                        00011700
jobname = "CMS"                                                         00011800
stepname = "CMS" /*MVSVAR('SYMDEF','S')*/                               00011902
                                                                        00012100
select                                                                  00012200
   when activity = 'START' then do                                      00012300
      "OPER 'S "jobname"."stepname"'"                                   00012401
      end                                                               00012600
                                                                        00012700
   when activity = 'STOP' then do                                       00012800
      "OPER 'P "jobstep(jobname)"'"                                     00012900
      "WAIT SECONDS(2)"                                                 00013005
      "OPER 'P "jobstep(jobname)"'"                                     00013105
      end                                                               00013200
                                                                        00013300
   otherwise                                                            00013400
/*%INCLUDE AO$EVENT */                                                  00013504
   end                                                                  00014000
return                                                                  00015000
                                                                        00016000
/*%INCLUDE AO$ERROR */                                                  00017000
                                                                        00018000
