/* Rexx */                                                              00012011
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00013011
/*%Copyright All Rights Reserved.  */                                   00014011
                                                                        00015011
/*%INCLUDE AO$EXC */                                                    00016011
/*%INCLUDE AO$TRACE */                                                  00017011
/*%INCLUDE AO$ARG */                                                    00018011
                                                                        00019011
Parse Upper Var Arg arg1 arg2 .                                         00020011
                                                                        00030011
If arg2 = '.' Then arg2 = ''                                            00040011
activity = space(arg1 arg2)                                             00050011
                                                                        00060011
Select                                                                  00070011
   When activity = 'START' Then Do                                      00080011
      if SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO") = 0 Then Do  00090011
         activity = 'EVENT START'                                       00100011
         End                                                            00110011
      Else Do                                                           00120011
         "OPER 'S IEECMDPF'"                                            00121011
         End                                                            00150011
      End                                                               00160011
                                                                        00170011
   When activity = 'START SUCCESS' Then Do                              00180011
      RC = value("AOM.Resource."Src.Exec".Info",date('S') time())       00190011
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00200011
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00210011
      End                                                               00220011
                                                                        00230011
   When activity = 'START FAILURE' Then Do                              00240011
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00250011
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00260011
      RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")            00270011
      End                                                               00280011
                                                                        00290011
   When activity = 'STOP' Then Do                                       00300011
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00310011
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00320011
      activity = 'EVENT STOP'                                           00330011
      End                                                               00340011
                                                                        00350011
   Otherwise                                                            00360011
/*%INCLUDE AO$EVENT */                                                  00370011
   End                                                                  00380011
Return                                                                  00390011
                                                                        00400011
/*%INCLUDE AO$ERROR */                                                  00410011
                                                                        00420011
