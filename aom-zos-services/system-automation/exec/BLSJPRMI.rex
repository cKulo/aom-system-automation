/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
parse upper var arg arg1 arg2 .                                         00010800
                                                                        00010900
if arg2 = '.' then arg2 = ''                                            00011000
activity = space(arg1 arg2)                                             00011100
                                                                        00011200
select                                                                  00011300
   when activity = 'START' then do                                      00011400
      "OPER 'S BLSJPRMI'"                                               00011600
      end                                                               00011800
                                                                        00011900
   when activity = 'STARTED' then do                                    00012001
      rc = value("AOM.Resource."Src.Exec".Status",activity)             00013001
      rc = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")                  00014004
      end                                                               00015001
                                                                        00016001
   when activity = 'START FAILED' then do                               00017001
      rc = value("AOM.Resource."Src.Exec".Status",activity)             00018001
      rc = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")                  00019004
      end                                                               00020001
                                                                        00030001
   otherwise                                                            00030700
/*%INCLUDE AO$EVENT */                                                  00030803
   end                                                                  00030900
return                                                                  00031000
                                                                        00032000
/*%INCLUDE AO$ERROR */                                                  00033000
                                                                        00034000
