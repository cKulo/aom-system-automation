/* Rexx */                                                              00020001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00030001
/*%Copyright All Rights Reserved.  */                                   00040001
                                                                        00050001
/*%INCLUDE AO$EXC */                                                    00060001
/*%INCLUDE AO$TRACE */                                                  00070001
/*%INCLUDE AO$ARG */                                                    00080001
                                                                        00090001
Parse Upper Var Arg arg1 arg2 .                                         00100008
                                                                        00110001
If arg2 = '.' Then arg2 = ''                                            00120008
activity = space(arg1 arg2)                                             00130008
                                                                        00140001
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00150008
                                                                        00160001
If AOTTYPE = 'WTO' Then Do                                              00170008
   Parse Var AOTEXT msgid .                                             00180008
   Select                                                               00190008
      When msgid = 'IST530I' Then Call ProcessIST530I                   00200008
      Otherwise                                                         00290008
      End                                                               00300008
   End                                                                  00310008
                                                                        00320004
If AOTTYPE = 'CMD',                                                     00330008
 ! AOTTYPE = 'TOD' Then Do                                              00340008
   Select                                                               00353008
      When activity = 'START' Then Do                                   00354008
         "TRAP DEL("Src.TrapId"*)"                                      00355006
                                                                        00356004
         "TRAP ADD("Src.TrapId"IEF403I)",                               00359906
          "WTO('IEF403I NET - STARTED*')",                              00360004
          "ACTION('OPER ''MCF ADD NETSTART''')",                        00360104
          "LOG",                                                        00360204
          "ENABLE"                                                      00360304
                                                                        00360404
         "TRAP ADD("Src.TrapId"IST020I)",                               00360506
          "WTO('IST020I VTAM INITIALIZATION COMPLETE*')",               00360604
          "ACTION('OPER ''MCF DEL NETSTART''')",                        00360704
          "LOG",                                                        00360804
          "ENABLE"                                                      00360904
                                                                        00361004
         "TRAP ADD("Src.TrapId"IST097I)",                               00361806
          "WTO('IST097I Halt ACCEPTED*')",                              00361908
          "ACTION('OPER ''MCF ADD NETSTOP''')",                         00362004
          "LOG",                                                        00362104
          "ENABLE"                                                      00362204
                                                                        00368604
         "TRAP ADD("Src.TrapId"IEF404I)",                               00368706
          "WTO('IEF404I NET - ENDED*')",                                00368804
          "ACTION('OPER ''MCF DEL NETSTOP''')",                         00368904
          "LOG",                                                        00369004
          "ENABLE"                                                      00369104
                                                                        00369204
/*                                                                      00369304
   IST530I CHAR CODED PENDING FROM HOSTAUAT TO TTRGU461 FOR **NA**      00369404
*/                                                                      00369504
         "TRAP ADD("Src.TrapId"IST530I)",                               00369606
          "WTO('IST530I CHAR CODED PENDING')",                          00369704
          "ACTION('EX "Src.Exec"')",                                    00369804
          "LOG",                                                        00369904
          "ENABLE"                                                      00370004
                                                                        00370104
         End                                                            00371408
                                                                        00371504
      When activity = 'STOP' Then Do                                    00371608
         "TRAP DEL("Src.TrapId"*)"                                      00371706
         End                                                            00371808
      Otherwise                                                         00371908
      End                                                               00372008
   End                                                                  00372108
Return                                                                  00372208
                                                                        00373004
                                                                        00380001
ProcessIST530I: Procedure Expose aotext aosid                           00390008
/*                                                                      00400001
   IST530I CHAR CODED PENDING FROM HOSTAUAT TO TTRGU461 FOR **NA**      00410001
*/                                                                      00430001
   Parse Var AOTEXT msgid runame " PENDING FROM ",                      00440008
                          fromnetid " TO ",                             00441001
                          tonetid " FOR ",                              00442001
                          fornodename                                   00443001
                                                                        00443101
   If runame = "CHAR CODED" Then Do                                     00444008
/*    "OPER 'RO "aosid",V NET,INACT,I,ID="fornodename"'"*/              00450001
      "OPER 'RO "aosid",V NET,INACT,I,ID="tonetid"'"                    00450101
      "WAIT SECONDS(5)"                                                 00450207
/*    "OPER 'RO "aosid",V NET,ACT,ID="fornodename"'"*/                  00451001
      "OPER 'RO "aosid",V NET,ACT,ID="tonetid"'"                        00451101
      End                                                               00452008
                                                                        00453001
   Return                                                               00460008
                                                                        00470001
                                                                        00990001
/*%INCLUDE AO$ERROR */                                                  01000001
                                                                        01010001
