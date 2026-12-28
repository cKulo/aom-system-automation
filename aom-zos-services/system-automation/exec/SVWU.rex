/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 .                                         00090000
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
/*                                                                      00131000
call SYSVGET 'AOSYSID'                                                  00140000
Select                                                                  00141000
   When AOSYSID = 'SY3' then do                                         00142000
      jobname = "SVW"                                                   00143000
      end                                                               00144000
   otherwise                                                            00145000
   jobname = "SVW"                                                      00146000
   end */                                                               00147000
jobname = "SVWU"                                                        00147100
                                                                        00148000
Select                                                                  00149000
   When activity = 'START' Then Do                                      00150000
      "OPER 'S "jobname"'"                                              00160000
      End                                                               00170000
                                                                        00180000
   When activity = 'STOP' Then Do                                       00190000
      "OPER 'P "jobstep(jobname)"'"                                     00200000
      End                                                               00210000
                                                                        00220000
   Otherwise                                                            00230000
/*%INCLUDE AO$EVENT */                                                  00240000
   End                                                                  00250000
Return                                                                  00260000
                                                                        00270000
/*%INCLUDE AO$ERROR */                                                  00280000
                                                                        00290000
