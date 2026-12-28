/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.94  2009.10.02   08:51:12.793011 */             00003193
/*                                                                      00004000
   This REXX EXEC is invoked by the Initialization REXX EXEC AOM$SYSx.  00004103
   Use this EXEC to start any installation EXEC during startup of       00004203
   AF/Operator.                                                         00004303
                                                                        00004400
*/                                                                      00004500
                                                                        00004603
/*%INCLUDE AO$EXC */                                                    00004803
/*%INCLUDE AO$TRACE */                                                  00004909
                                                                        00005003
Call SYSVGET 'AOSYSID'                                                  00005135
                                                                        00005400
ID = 0                                                                  00005555
                                                                        00005655
"TRAP DEL("Src.TrapId"*)"                                               00005955
                                                                        00006055
RC = SHARVGET("SYSTEM","AOM.Startup.Phase")                             00006145
If AOM.Startup.Phase = 0 Then AOM.Startup.Phase = 2                     00006235
                                                                        00006325
                                                                        00006451
If AOM.Startup.Phase = 1 Then Do  /* AOM start after IPL */             00006579
   RC = EXEC('AUTOWLM', 'INIT')                                         00006655
   End                                                                  00006779
                                                                        00006879
If AOM.Startup.Phase = 2 Then Do  /* AOM restart */                     00006979
   If active('AOMPOVI') Then RC = EXEC('AOMPOVI', 'START SUCCESS')      00007388
   If active('CADS') Then RC = EXEC('CADS', 'START SUCCESS')            00007480
   If active('CA7') Then RC = EXEC('CA7', 'START SUCCESS')              00007580
   If active('JES3') Then RC = EXEC('JES3', 'START SUCCESS')            00007689
   End                                                                  00007789
                                                                        00007889
RC = EXEC('AOM$XCF', 'START')                                           00007989
RC = EXEC('AOM$MCF', 'START')                                           00008089
RC = EXEC('AUTOWTOR', 'START')                                          00008189
/*RC = EXEC('DFH####', 'START . TCICS*'*/                               00008289
RC = EXEC('AUTOWLM', 'START')                                           00008389
RC = EXEC('AUTONET', 'START')                                           00008489
RC = EXEC('AUTOTCP', 'START')                                           00008589
RC = EXEC('AUTOSMF', 'START')                                           00008689
RC = EXEC('AUTOOPER', 'START')                                          00008789
/*RC = EXEC('AUTOCMD', 'START') no more required for DFHSM */           00008889
RC = EXEC('AUTOMAIL', 'START',, 'SY1, SY2')                             00008991
RC = EXEC('AUTOASM', 'START')                                           00009089
RC = EXEC('AUTOCONS', 'START')                                          00009187
RC = EXEC('AUTOCA1', 'START')                                           00009287
RC = EXEC('AUTODB2', 'START')                                           00009387
RC = EXEC('AUTOHSM', 'START')                                           00009487
RC = EXEC('AUTOUSS', 'START')                                           00009587
/*RC = EXEC('AUTOECS', 'START')*/                                       00009687
RC = EXEC('AOM$EXEC', 'START')                                          00009787
/*RC = EXEC('AOM$AOB', 'START')     started by AOM$AOM */               00009887
/*RC = EXEC('AOM$TCP', 'START',120) started by AOM$AOM */               00009987
RC = EXEC('AOM$RS', 'START . COM1', 120)                                00010087
/*RC = EXEC('AOM$PBK', 'START GLOBAL')      Phone Book Sysplex Mode */  00010187
RC = EXEC('AOM$PBK', 'START LOCAL')   /* Phone Book Local Mode */       00010287
RC = EXEC('ONCALL', 'START')                                            00010387
RC = EXEC('ONCALL', 'ENABLE',, 'SY2')                                   00010487
RC = EXEC('AUTOJOBS', 'START',, 'SY1, SY2, SY5')                        00010587
RC = EXEC('AUTODST', 'START')                                           00010687
/*RC = EXEC('AUTOJES', 'START') function moved to jes3 */               00010789
RC = EXEC('SYSLOG', 'INIT',, 'SY2')                                     00010887
RC = EXEC('SYSLOG', 'START',, 'SY2')                                    00010987
                                                                        00011087
/*RC = EXEC('ALPS', 'START . P5',,'SY2') Travi is gone with the wind*/  00011192
/*RC = EXEC('PRINTWAY', 'START',,'SY2') KUL 20091002 */                 00011293
/*RC = EXEC('AOM$ENV', 'START')   CICS Exception Monitoring */          00011390
/*RC = EXEC('AOM$XOC', 'START')   CICS Exception Monitoring */          00011490
                                                                        00012081
Return                                                                  00018451
                                                                        00018551
                                                                        00018655
Exec: Procedure Expose Src. ID AOSYSID                                  00018759
                                                                        00018855
   Parse Arg Script, Parms, Delay, System                               00018959
                                                                        00019054
   If arg(3, 'Omitted') Then Delay = 0                                  00019154
                                                                        00019259
   If arg(4, 'Exists') Then Do                                          00019359
      System = space(translate(System, ' ', ','))                       00019459
      If wordpos("/"AOSYSID, System) > 0 Then Return 4                  00019659
      If wordpos(AOSYSID, System) = 0,                                  00019759
       & wordpos('*', System) = 0 Then Return 4                         00019859
      End                                                               00020059
                                                                        00020159
   TRAPID = TrapId()                                                    00020259
                                                                        00020359
/* "TRAP DELETE("TRAPID")"*/                                            00020459
                                                                        00020559
   If Delay = 0 Then Do                                                 00020659
      TrapParms = ""                                                    00020759
      TimeSpec = '*'                                                    00020859
      End                                                               00020959
   Else Do                                                              00021059
      TrapParms = "INTERVAL(1) MATCHLIM(2)",                            00021159
                  "ALTACT('TRAP DELETE(&&AOTRAP)')"                     00021259
      TimeSpec = ZSECONDS(Delay)                                        00021364
      End                                                               00021559
                                                                        00021659
   "TRAP ADD("TRAPID")",                                                00021759
              "TOD("TimeSpec")",                                        00021859
              TrapParms,                                                00021959
              "ENABLE LOG",                                             00022059
              "ACTION('EX "Script" ''"Parms"''')"                       00022159
                                                                        00022259
   RC = AFDISPAT('')                                                    00022359
                                                                        00022459
   Return 0                                                             00022559
                                                                        00022659
                                                                        00022759
TrapId:                                                                 00022859
   return Src.TrapId''right(value('ID',ID+1),8,'0')                     00022959
                                                                        00023059
/*%INCLUDE AO$ERROR */                                                  00024047
                                                                        00030003
