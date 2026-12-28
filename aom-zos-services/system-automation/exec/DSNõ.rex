/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.14  2005.03.10   10:09:32.042331 */             00021114
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021300
/*%INCLUDE AO$TRACE */                                                  00021400
/*%INCLUDE AO$ARG */                                                    00021500
                                                                        00021600
Parse Upper Var Arg arg1 arg2 arg3 .                                    00021704
                                                                        00021800
If arg2 = '.' Then arg2 = ''                                            00021904
activity = space(arg1 arg2)                                             00022004
                                                                        00022100
SSID = arg3                                                             00022200
Select                                                                  00022304
   When SSID = 'DSNA' Then crc = '-'SSID                                00022404
   When SSID = 'DSNB' Then crc = '-'SSID                                00022504
   When SSID = 'DSNC' Then crc = '-'SSID                                00022604
   When SSID = 'DSND' Then crc = '-'SSID                                00022704
   When SSID = 'DSNY' Then crc = '-'SSID                                00022804
   When SSID = 'R3P1' Then crc = '-'SSID                                00022904
   When SSID = 'R3T1' Then crc = '-'SSID                                00023005
   When SSID = 'R3X1' Then crc = '-'SSID                                00023107
   When SSID = 'R3Y1' Then crc = '-'SSID                                00023207
   Otherwise                                                            00023307
      Call INFO 'DATABASE 2 Subsystem' SSID 'is not supported'          00023407
      Exit                                                              00023507
   End                                                                  00023607
Src.Resource = SSID                                                     00023710
                                                                        00023807
Select                                                                  00023907
   When activity = 'START' Then Do                                      00024007
      "OPER '"crc" START DB2'"                                          00024107
      End                                                               00024207
                                                                        00024307
/* When activity = 'START SUCCESS' Then Do                              00024412
      Select                                                            00024507
         When ssid = 'DSNA' Then Do                                     00024607
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS1) TOD(*) ENABLE",         00024707
              "ACTION('EX CICS ''DSNC STRT TCICS1''')"                  00024807
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS2) TOD(*) ENABLE",         00024907
              "ACTION('EX CICS ''DSNC STRT TCICS2''')"                  00025007
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS3) TOD(*) ENABLE",         00025107
              "ACTION('EX CICS ''DSNC STRT TCICS3''')"                  00025207
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS10) TOD(*) ENABLE",        00025307
              "ACTION('EX CICS ''DSNC STRT TCICS10''')"                 00025407
            End                                                         00026004
         When ssid = 'DSNB' Then Do                                     00026104
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS1) TOD(*) ENABLE",         00026204
              "ACTION('EX CICS ''DSNC STRT PCICS1''')"                  00026304
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS2) TOD(*) ENABLE",         00026404
              "ACTION('EX CICS ''DSNC STRT PCICS2''')"                  00026504
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS3) TOD(*) ENABLE",         00026604
              "ACTION('EX CICS ''DSNC STRT PCICS3''')"                  00026704
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS4) TOD(*) ENABLE",         00026804
              "ACTION('EX CICS ''DSNC STRT PCICS4''')"                  00026904
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS10) TOD(*) ENABLE",        00027204
              "ACTION('EX CICS ''DSNC STRT PCICS10''')"                 00027304
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS11) TOD(*) ENABLE",        00027404
              "ACTION('EX CICS ''DSNC STRT PCICS11''')"                 00027504
            End                                                         00027604
         Otherwise                                                      00027704
         End                                                            00027804
/*    Call RCFEVENT Src.Exec, SSID, activity */                         00027909
      End */                                                            00028012
                                                                        00028104
   When activity = 'STOP' Then Do                                       00028204
      "OPER '"crc" STOP DB2'"                                           00028304
      "OPER '"crc" DISPLAY THREAD(*)'"                                  00028406
      RC = CancelThread(crc)                                            00028504
      End                                                               00028604
                                                                        00028704
   When activity = 'CANCEL THREAD' Then Do                              00028804
      RC = CancelThread(crc)                                            00028904
      End                                                               00029004
                                                                        00029104
   Otherwise                                                            00029204
/*%INCLUDE AO$EVENT */                                                  00029509
   End                                                                  00029604
Return                                                                  00029704
                                                                        00029804
CancelThread: Procedure                                                 00029904
                                                                        00030004
   Parse Upper Arg crc                                                  00030104
                                                                        00030204
   cmd = "'"crc" DIS THREAD(*) LOC(*)'"                                 00030314
                                                                        00030404
   RC = REDIRECT("line.", "*")                                          00030504
   "OPER "cmd" RESP ENDMSG(DSN9022I)"                                   00031014
   RC = REDIRECT("OFF")                                                 00031114
                                                                        00031214
   Do i = 1 to line.0                                                   00031314
      If pos('SERVER',line.i) > 0 Then Do                               00031414
         line = space(line.i)                                           00031514
         Parse Var line . . . . . . . . token .                         00031614
         "OPER '"crc" CANCEL THREAD("token")'"                          00031714
         End                                                            00031914
      End                                                               00032014
   Return 0                                                             00032114
/*%INCLUDE AO$ERROR */                                                  00033014
                                                                        00040004
