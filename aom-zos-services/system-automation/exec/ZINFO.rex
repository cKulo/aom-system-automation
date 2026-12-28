/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00011000
/*%Copyright All Rights Reserved.  */                                   00012000
/*%Copyright Version 01.17  2008.04.04   10:08:57.924829 */             00012116
                                                                        00013000
/*%INCLUDE AO$EXC */                                                    00014000
/*%INCLUDE AO$TRACE */                                                  00014100
                                                                        00014202
WTONR = 0                                                               00014310
                                                                        00014410
If queued() > 0 Then Do                                                 00014503
   Queue "***"                                                          00014616
   If queued() > 32 Then Do                                             00014716
      If arg(1,'Exists') Then Say arg(1)                                00014916
      Do i = 1 to queued()                                              00015516
         Parse Pull Line                                                00015616
         Say Line                                                       00016016
         End                                                            00016116
      End                                                               00016216
   Else Do                                                              00016316
      If arg(2,'Exists') Then Destination = arg(2)                      00016416
      Else Do                                                           00016516
         RC = SHARVGET("SYSTEM","AOM.WTO.")                             00016616
         Destination = "ROUT("AOM.Wto.Rout")",                          00016716
                       "DESC("AOM.Wto.Desc")"                           00016816
         Call GLBVGET "AOTTYPE", "AOCONNM"                              00016916
         If (AOTTYPE = 'CMD' ! AOTTYPE = 'WTO') Then Do                 00017016
            If AOCONNM >< '',                                           00017116
             & AOCONNM >< 'INTERNAL' Then Do                            00017216
               Destination = "CONSOLE("AOCONNM")"                       00017316
               End                                                      00017416
            End                                                         00017516
         End                                                            00017616
                                                                        00018016
      If arg(1,'Exists') Then Do                                        00020716
         Z99W = arg(1)                                                  00020816
         RC = GLBVPUT("Z99W")                                           00020916
         End                                                            00021016
      Z99W0 = queued()                                                  00021116
      RC = GLBVPUT("Z99W0")                                             00021216
      Do i = 1 to queued()                                              00021316
         Parse Pull Line                                                00021416
   /*    Call Value 'Z99W'i, ZQUOTE(Line) */                            00021516
         Call Value 'Z99W'i, Line                                       00021616
         RC = GLBVPUT("Z99W"i)                                          00021716
         Say Line                                                       00021816
         End                                                            00021916
      "MLWTO Z99W" Destination " WTONO(WTONR)"                          00022016
      RC = GLBVGET("WTONR")                                             00022116
      End                                                               00022216
   End                                                                  00022316
                                                                        00022416
Return WTONR                                                            00022516
                                                                        00022616
/*%INCLUDE AO$ERROR */                                                  00022716
                                                                        00023000
