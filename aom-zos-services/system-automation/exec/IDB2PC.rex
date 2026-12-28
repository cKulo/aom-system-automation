/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2006.01.24   18:34:59.413300 */              00031001
                                                                        00032000
/*%INCLUDE AO$EXC */                                                    00033000
/*%INCLUDE AO$TRACE */                                                  00034000
/*%INCLUDE AO$ARG */                                                    00035000
                                                                        00036000
parse upper var arg arg1 arg2 .                                         00037000
                                                                        00038000
if arg2 = '.' then arg2 = ''                                            00039000
activity = space(arg1 arg2)                                             00040000
                                                                        00050000
jobname = Src.Exec                                                      00060001
                                                                        00070000
select                                                                  00080000
   when activity = 'START' then do                                      00090000
      "OPER 'S "jobname"'"                                              00100000
      end                                                               00110000
                                                                        00120000
   when activity = 'STOP' then do                                       00130000
      "OPER 'P "jobstep(jobname)"'"                                     00140000
      end                                                               00150000
                                                                        00160000
   when activity = 'STOP CANCEL' then do                                00210000
      "OPER 'C "jobstep(jobname)"'"                                     00220000
      end                                                               00230000
                                                                        00240000
   otherwise                                                            00250000
/*%INCLUDE AO$EVENT */                                                  00260000
   end                                                                  00270000
return                                                                  00280000
                                                                        00290000
/*%INCLUDE AO$ERROR */                                                  00291000
                                                                        00292000
