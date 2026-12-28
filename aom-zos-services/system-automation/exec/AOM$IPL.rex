/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.09  2005.02.01   14:03:43.277444 */             00003109
/*                                                                      00004000
                                                                        00004100
   This EXEC verifies the Startup mode (new IPL or AF/Operator          00004200
   restart) and performs initial setup.                                 00004300
                                                                        00004400
*/                                                                      00004500
                                                                        00004600
/*%INCLUDE AO$EXC */                                                    00004700
/*%INCLUDE AO$TRACE */                                                  00004800
/*%INCLUDE AO$ARG */                                                    00004900
                                                                        00005000
Parse Upper Var Arg arg1 arg2 arg3 .                                    00006005
                                                                        00007000
If arg2 = '.' Then arg2 = ''                                            00008005
activity = space(arg1 arg2)                                             00009005
                                                                        00009100
If IPLINFO() = 4 Then Do                                                00011006
   RC = SHARVGET("SYSTEM","AOM.IPL.Info")                               00011306
   Say 'New IPL in progress ...     at ' AOM.IPL.Info                   00012006
   Say ' '                                                              00013006
   AOM.IPL.Request = "PROMPT"                                           00013106
   AOM.RCF.Restart.Type = "COLD"                                        00013406
   AOM.Startup.Phase = 1                                                00013606
   RC = SHARVPUT("SYSTEM","AOM.IPL.Request","CKPT")                     00013706
   RC = SHARVDEL("SYSTEM","AOM.Resource.")                              00013906
   End                                                                  00014006
Else Do                                                                 00014106
   Say 'Restart of AF/Operator in progress ...'                         00014206
   Say ' '                                                              00014306
   AOM.RCF.Restart.Type = "WARM"                                        00014406
   RC = SHARVGET("SYSTEM","AOM.Startup.Phase")                          00014506
   If AOM.Startup.Phase = 0 Then AOM.Startup.Phase = 2                  00014606
   End                                                                  00016006
                                                                        00016106
RC = SHARVPUT("SYSTEM","AOM.RCF.")                                      00017006
RC = SHARVPUT("SYSTEM","AOM.Startup.Phase")                             00018006
                                                                        00020005
Return                                                                  00022005
                                                                        00023000
                                                                        00024000
/*%INCLUDE AO$ERROR */                                                  00050000
                                                                        00060000
