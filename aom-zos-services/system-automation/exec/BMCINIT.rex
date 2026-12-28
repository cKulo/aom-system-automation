/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010807
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011007
activity = space(arg1 arg2)                                             00011107
                                                                        00011200
Select                                                                  00011307
   When activity = 'START' Then Do                                      00011407
      if SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO") = 0 Then Do  00011515
         activity = 'EVENT START'                                       00011615
         End                                                            00011715
      Else Do                                                           00011815
         "OPER 'S BMCINIT'"                                             00012115
         End                                                            00012215
      End                                                               00012315
                                                                        00012415
   When activity = 'START SUCCESS' Then Do                              00012908
      RC = value("AOM.Resource."Src.Exec".Info",date('S') time())       00013015
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00013108
      RC = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")                  00013214
      End                                                               00013308
                                                                        00013408
   When activity = 'START FAILURE' Then Do                              00013508
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00013608
      RC = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")                  00013714
      RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")            00013815
      End                                                               00013908
                                                                        00014008
   When activity = 'STOP' Then Do                                       00014108
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00014208
      RC = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")                  00014314
      activity = 'EVENT STOP'                                           00014413
      End                                                               00014808
                                                                        00014908
   Otherwise                                                            00015008
/*%INCLUDE AO$EVENT */                                                  00015213
   End                                                                  00015307
Return                                                                  00016007
                                                                        00017000
/*%INCLUDE AO$ERROR */                                                  00018000
                                                                        00019000
