/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00012006
/*%Copyright All Rights Reserved.  */                                   00013000
/*%Copyright Version 01.13  2004.12.14   18:33:40.982588 */             00013113
                                                                        00014000
/*%INCLUDE AO$EXC */                                                    00014112
/*%INCLUDE AO$TRACE */                                                  00014212
                                                                        00014313
AOM.Wto.Rout = "1"                                                      00014413
AOM.Wto.Desc = "4"                                                      00014513
AOM.Wto.MsgPrefix = "!AOM"                                              00014613
                                                                        00014713
rc = SHARVGET("SYSTEM","AOM.WTO.")                                      00014812
                                                                        00014912
if arg() > 1 then do                                                    00015005
   parse arg msgid msgtext                                              00016005
   end                                                                  00017305
else do                                                                 00017405
   msgid = AOM.Wto.MsgPrefix'0000'                                      00017507
   parse arg msgtext                                                    00017605
   end                                                                  00017705
                                                                        00017805
say msgid"  "msgtext                                                    00017905
"WTO ' "msgtext"'",                                                     00019805
     "MSGID("msgid")",                                                  00019905
     "ROUT("AOM.Wto.Rout")",                                            00020007
     "DESC("AOM.Wto.Desc")"                                             00020107
                                                                        00020207
return                                                                  00020600
                                                                        00020712
/*%INCLUDE AO$ERROR */                                                  00020812
                                                                        00020912
