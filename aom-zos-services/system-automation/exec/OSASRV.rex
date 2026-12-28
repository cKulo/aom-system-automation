/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 .                                         00021601
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021801
activity = space(arg1 arg2)                                             00021901
                                                                        00022000
jobname = "OSASRV"                                                      00022100
                                                                        00022200
Select                                                                  00022301
   When activity = 'START' Then Do                                      00022401
      "OPER 'S "jobname"'"                                              00022500
      End                                                               00022601
                                                                        00022700
   When activity = 'STOP' Then Do                                       00022801
      "OPER 'P "jobstep(jobname)"'"                                     00022900
      End                                                               00023001
                                                                        00023103
   when activity = 'STOP CANCEL' then do                                00023203
      Call ZCANCEL jobname                                              00023303
      end                                                               00023403
                                                                        00024000
   Otherwise                                                            00025001
/*%INCLUDE AO$EVENT */                                                  00026002
   End                                                                  00027001
Return                                                                  00028001
                                                                        00028100
/*%INCLUDE AO$ERROR */                                                  00028200
                                                                        00028300
