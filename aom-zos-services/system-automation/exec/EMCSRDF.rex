/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00021001
                                                                        00021101
/*%INCLUDE AO$EXC */                                                    00021201
/*%INCLUDE AO$TRACE */                                                  00021301
/*%INCLUDE AO$ARG */                                                    00021401
                                                                        00021501
parse upper var arg arg1 arg2 .                                         00021601
                                                                        00021701
if arg2 = '.' then arg2 = ''                                            00021801
activity = space(arg1 arg2)                                             00021901
                                                                        00022001
jobname = "EMCSRDF"                                                     00022104
                                                                        00022201
select                                                                  00022301
   when activity = 'START' then do                                      00022401
      "OPER 'S "jobname"'"                                              00022504
      end                                                               00022601
                                                                        00022701
   when activity = 'STOP' then do                                       00025001
      "OPER 'P "jobstep(jobname)"'"                                     00026001
      end                                                               00027001
                                                                        00028001
   otherwise                                                            00028501
/*%INCLUDE AO$EVENT */                                                  00028603
   end                                                                  00028701
return                                                                  00028801
                                                                        00028901
/*%INCLUDE AO$ERROR */                                                  00029001
                                                                        00030001
