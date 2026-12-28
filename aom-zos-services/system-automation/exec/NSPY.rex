/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010803
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011003
activity = space(arg1 arg2)                                             00011103
                                                                        00011200
/*                                                                      00011307
call SYSVGET 'AOSYSID'                                                  00011505
Select                                                                  00011605
   When AOSYSID = 'SY3' then do                                         00011705
      jobname = "NSPY3"                                                 00011805
      end                                                               00012005
   otherwise                                                            00012107
   jobname = "NSPY"                                                     00012205
   end*/                                                                00012407
                                                                        00012500
jobname = "NSPY"                                                        00012607
                                                                        00012707
Select                                                                  00012803
   When activity = 'START' Then Do                                      00012903
      "OPER 'S "jobname"'"                                              00013006
      End                                                               00013103
                                                                        00013200
   When activity = 'STOP' Then Do                                       00013303
      "OPER 'P "jobstep(jobname)"'"                                     00013400
      End                                                               00014003
                                                                        00015000
   Otherwise                                                            00016003
/*%INCLUDE AO$EVENT */                                                  00017004
   End                                                                  00018003
Return                                                                  00019003
                                                                        00020000
/*%INCLUDE AO$ERROR */                                                  00030000
                                                                        00040000
