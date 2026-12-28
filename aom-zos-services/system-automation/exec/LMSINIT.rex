/* Rexx */                                                              00011604
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00011704
/*%Copyright All Rights Reserved.  */                                   00011804
                                                                        00011904
/*%INCLUDE AO$EXC */                                                    00012004
/*%INCLUDE AO$TRACE */                                                  00013004
/*%INCLUDE AO$ARG */                                                    00014004
                                                                        00015004
Parse Upper Var Arg arg1 arg2 .                                         00016004
                                                                        00017004
If arg2 = '.' Then arg2 = ''                                            00018004
activity = space(arg1 arg2)                                             00019004
                                                                        00020004
Select                                                                  00030004
   When activity = 'START' Then Do                                      00040004
      if SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO") = 0 Then Do  00050004
         activity = 'EVENT START'                                       00060004
         End                                                            00070004
      Else Do                                                           00080004
         "OPER 'S LMSINIT'"                                             00081004
         End                                                            00110004
      End                                                               00120004
                                                                        00130004
   When activity = 'START SUCCESS' Then Do                              00140004
      RC = value("AOM.Resource."Src.Exec".Info",date('S') time())       00150004
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00160004
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00170004
      End                                                               00180004
                                                                        00190004
   When activity = 'START FAILURE' Then Do                              00200004
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00210004
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00220004
      RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")            00230004
      End                                                               00240004
                                                                        00250004
   When activity = 'STOP' Then Do                                       00260004
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00270004
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00280004
      activity = 'EVENT STOP'                                           00290004
      End                                                               00300004
                                                                        00310004
   Otherwise                                                            00320004
/*%INCLUDE AO$EVENT */                                                  00330004
   End                                                                  00340004
Return                                                                  00350004
                                                                        00360004
/*%INCLUDE AO$ERROR */                                                  00370004
                                                                        00380004
