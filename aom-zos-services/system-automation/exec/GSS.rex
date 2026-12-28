/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.5  2006.01.24   21:17:44.328915 */              00031004
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
parse upper var arg arg1 arg2 .                                         00090000
                                                                        00100000
if arg2 = '.' then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
jobname = Src.Exec                                                      00140004
                                                                        00150000
select                                                                  00160000
   when activity = 'START' then do                                      00170000
      "OPER 'S "jobname"'"                                              00180000
      end                                                               00190000
                                                                        00200000
   when activity = 'STOP' then do                                       00210000
      "OPER 'P "jobstep(jobname)"'"                                     00230000
      end                                                               00240000
                                                                        00250000
   when activity = 'STOP QUICK' then do                                 00260003
      "OPER 'F "jobstep(jobname)",STOP FORCE'"                          00270003
      end                                                               00280003
                                                                        00290003
   when activity = 'STOP CANCEL' then do                                00291003
      "OPER 'C "jobstep(jobname)"'"                                     00292003
      end                                                               00293003
                                                                        00294003
   otherwise                                                            00300000
/*%INCLUDE AO$EVENT */                                                  00310002
   end                                                                  00320000
return                                                                  00330000
                                                                        00340000
/*%INCLUDE AO$ERROR */                                                  00350000
                                                                        00360000
