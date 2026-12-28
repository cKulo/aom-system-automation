/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010101
/*%Copyright All Rights Reserved.  */                                   00010201
                                                                        00010301
/*%INCLUDE AO$EXC */                                                    00010401
/*%INCLUDE AO$TRACE */                                                  00010501
/*%INCLUDE AO$ARG */                                                    00010601
                                                                        00010701
Parse Upper Var Arg arg1 arg2 .                                         00010801
                                                                        00010901
If arg2 = '.' Then arg2 = ''                                            00011001
activity = space(arg1 arg2)                                             00011101
                                                                        00011201
jobname = Src.Exec                                                      00011301
                                                                        00011401
select                                                                  00011501
   when activity = 'START' then do                                      00011601
      "OPER 'S "jobname"'"                                              00011701
      end                                                               00011801
                                                                        00011901
   when activity = 'STOP' then do                                       00012001
      "OPER 'P "jobstep(jobname)"'"                                     00012101
      end                                                               00012201
                                                                        00012301
   Otherwise                                                            00012401
/*%INCLUDE AO$EVENT */                                                  00012501
   End                                                                  00012601
Return                                                                  00012701
                                                                        00012801
/*%INCLUDE AO$ERROR */                                                  00012901
