/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2006.01.24   18:35:19.379723 */              00031001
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
jobname = Src.Exec                                                      00140001
                                                                        00150000
select                                                                  00160000
   when activity = 'START' then do                                      00170000
      "OPER 'S "jobname"'"                                              00180000
      end                                                               00190000
                                                                        00200000
   when activity = 'STOP' then do                                       00210000
      "OPER 'P "jobstep(jobname)"'"                                     00220000
      end                                                               00230000
                                                                        00240000
   when activity = 'STOP QUICK' then do                                 00250000
      "OPER 'F "jobstep(jobname)",STOP FORCE'"                          00260000
      end                                                               00270000
                                                                        00280000
   when activity = 'STOP CANCEL' then do                                00290000
      "OPER 'C "jobstep(jobname)"'"                                     00291000
      end                                                               00292000
                                                                        00293000
   otherwise                                                            00294000
/*%INCLUDE AO$EVENT */                                                  00295000
   end                                                                  00296000
return                                                                  00297000
                                                                        00298000
/*%INCLUDE AO$ERROR */                                                  00299000
                                                                        00300000
