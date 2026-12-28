/* Rexx */                                                              00011610
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00011710
/*%Copyright All Rights Reserved.  */                                   00011810
                                                                        00011910
/*%INCLUDE AO$EXC */                                                    00012010
/*%INCLUDE AO$TRACE */                                                  00013010
/*%INCLUDE AO$ARG */                                                    00014010
                                                                        00015010
Parse Upper Var Arg arg1 arg2 .                                         00016010
                                                                        00017010
If arg2 = '.' Then arg2 = ''                                            00018010
activity = space(arg1 arg2)                                             00019010
                                                                        00020010
Select                                                                  00030010
   When activity = 'START' Then Do                                      00040010
      if SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO") = 0 Then Do  00050010
         activity = 'EVENT START'                                       00060010
         End                                                            00070010
      Else Do                                                           00080010
         "OPER 'S IRRDPTAB'"                                            00081010
         End                                                            00110010
      End                                                               00120010
                                                                        00130010
   When activity = 'START SUCCESS' Then Do                              00140010
      RC = value("AOM.Resource."Src.Exec".Info",date('S') time())       00150010
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00160010
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00170010
      End                                                               00180010
                                                                        00190010
   When activity = 'START FAILURE' Then Do                              00200010
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00210010
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00220010
      RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")            00230010
      End                                                               00240010
                                                                        00250010
   When activity = 'STOP' Then Do                                       00260010
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00270010
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00280010
      activity = 'EVENT STOP'                                           00290010
      End                                                               00300010
                                                                        00310010
   Otherwise                                                            00320010
/*%INCLUDE AO$EVENT */                                                  00330010
   End                                                                  00340010
Return                                                                  00350010
                                                                        00360010
/*%INCLUDE AO$ERROR */                                                  00370010
                                                                        00380010
