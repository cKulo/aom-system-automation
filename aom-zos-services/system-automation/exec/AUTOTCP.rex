/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*%Copyright Version 01.8  2008.09.16   14:15:24.726978 */              00003107
/*                                                                      00004001
                                                                        00004101
                                                                        00004301
*/                                                                      00004901
/*%INCLUDE AO$EXC */                                                    00005001
/*%INCLUDE AO$TRACE */                                                  00006001
/*%INCLUDE AO$ARG */                                                    00007001
                                                                        00008001
Parse Upper Var Arg arg1 arg2 .                                         00009001
                                                                        00009101
If arg2 = '.' Then arg2 = ''                                            00009201
activity = space(arg1 arg2)                                             00009301
                                                                        00009401
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID', 'AOTRAP'                   00009503
Call SYSVGET 'AOSYSID'                                                  00009602
                                                                        00009701
If AOTTYPE = 'WTO' Then Do                                              00009803
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009901
                         Else Parse Var AOTEXT msgid .                  00010001
   Select                                                               00011001
/*    When msgid  = 'CBR3006I' Then Call ...*/                          00020001
      When activity = 'MONITOR OSPF' Then Call MonitorOSPFRouter        00020102
      Otherwise                                                         00020601
      End                                                               00020701
   End                                                                  00020801
                                                                        00020901
If AOTTYPE = 'CMD',                                                     00021003
 ! AOTTYPE = 'TOD' Then Do                                              00022003
   Select                                                               00023001
      When activity = 'START' Then Do                                   00024001
         "TRAP DEL("Src.TrapId"*)"                                      00025001
                                                                        00026001
/*                                                                      00026101
    IEF404I TCPOMPRT - ENDED - TIME=14.34.19                            00026201
*/                                                                      00026401
         "TRAP ADD("Src.TrapId"TCPOMPRTIEF404I)",                       00026501
          "WTO('IEF404I *')",                                           00026601
          "JOBNAME(TCPOMPRT) JOBTYPE(STC)",                             00026701
          "ACTION('EX "Src.Exec" ''MONITOR OSPF''')",                   00026802
          "LOG",                                                        00026901
          "ENABLE"                                                      00027001
                                                                        00028001
         End                                                            00034201
                                                                        00034301
      When activity = 'STOP' Then Do                                    00034401
         "TRAP DEL("Src.TrapId"*)"                                      00034501
         End                                                            00034601
                                                                        00034701
      Otherwise                                                         00034801
      End                                                               00034901
   End                                                                  00035001
                                                                        00036001
Return                                                                  00036101
                                                                        00036201
                                                                        00036301
                                                                        00036401
MonitorOSPFRouter: Procedure Expose Src. AOTRAP AOSID AOTEXT AOSYSID    00049102
                                                                        00049201
   call aom$smtp '',,                                                   00051002
                 'eMail(ONCALL-MVS)',,                                  00051102
                 'eMail(KUL)',,                                         00051202
                 '',,                                                   00051307
                 AOTEXT,,                                               00051406
                 AOTEXT                                                 00051506
                                                                        00051606
   RC = SHARVGET("SYSTEM","AOM.TCPIP.")                                 00051706
                                                                        00051806
   If AOM.TCPIP.AOSYSID.Status = 'STARTED' Then Do                      00051906
      "TRAP DISABLE("AOTRAP") WTO"                                      00052006
                                                                        00052106
      "WAIT CMD('S TCPOMPRT*',",                                        00052206
               "'START TCPOMPRT*')",                                    00052306
           "SECONDS(60)"                                                00052406
                                                                        00052506
      RC=GLBVGET('AOCASE')                                              00052606
      Select                                                            00052706
         When AOCASE = 1 Then Nop                                       00052806
         When AOCASE = 2 Then Nop                                       00052906
         Otherwise Do   /* time out */                                  00053002
            "WAIT WTO('EZZ7872I OMPROUTE FOUND ANOTHER ROUTING APPL*',",00054002
                     "'EZZ7898I OMPROUTE INITIALIZATION COMPLETE*')",   00054102
                 "JOBNAME(TCPOMPRT) JOBTYPE(STC)",                      00054202
                 "SECONDS(30)",                                         00054302
                 "AFTER('OPER ''S TCPOMPRT     issued by AOM''')"       00054402
            RC=GLBVGET('AOCASE')                                        00054602
            Select                                                      00054702
               When AOCASE = 1 Then Nop                                 00054802
               When AOCASE = 2 Then Nop                                 00054902
               Otherwise Do   /* time out */                            00055002
                  Msg = 'TCPOMPRT failed to start on' AOSID             00055102
                  RC = aom$sms('ONCALL-MVS' Msg)                        00055205
                  End                                                   00055302
               End                                                      00055402
            End                                                         00055502
         End                                                            00055602
                                                                        00055702
      "WAIT WTO('IEF404I TCPOMPRT - ENDED*')",                          00055802
           "JOBNAME(TCPOMPRT) JOBTYPE(STC)",                            00055902
           "SECONDS(20)"                                                00056002
      "TRAP ENABLE("AOTRAP") WTO"                                       00056102
      End                                                               00056202
   Else Do                                                              00056302
      Say '++' Src.Exec': TCPIP is' AOM.TCPIP.AOSYSID.Status,           00056402
          ', MONITOR OSPF request suspended'                            00056502
      End                                                               00056602
                                                                        00056702
   Return                                                               00056801
                                                                        00057001
                                                                        00061501
/*%INCLUDE AO$ERROR */                                                  00062001
                                                                        00070001
