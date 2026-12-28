/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.2  2006.02.21   10:16:38.318782 */              00021101
/*                                                                      00021200
<help>                                                                  00021300
                                                                        00021400
DATABASE 2                                                              00021500
                                                                        00021600
Activities and Qualifiers                                               00023500
                                                                        00023600
   AOM EX DB2 'activity qualifier ssid'                                 00023701
                                                                        00023800
   Required Parameter:                                                  00023900
                                                                        00024000
      activity     requested activity                                   00024100
      qualifier    enter a dot(.) if no qualifier is needed             00024200
      ssid         DB2 subsystem identifier                             00024301
                                                                        00024400
   START  .       ssid                                                  00024501
   START  DDF     ssid                                                  00024601
   STOP   .       ssid                                                  00024701
   STOP   DDF     ssid                                                  00024801
   CANCEL THREAD  ssid                                                  00024901
                                                                        00025000
                                                                        00025100
 mfg Kulovits/ITSOC                                                     00025200
                                                                        00025300
</help>                                                                 00025400
*/                                                                      00025500
/*%INCLUDE AO$EXC */                                                    00025600
/*%INCLUDE AO$TRACE */                                                  00025700
/*%INCLUDE AO$ARG */                                                    00025800
                                                                        00025900
Parse Upper Var Arg arg1 arg2 arg3 .                                    00026000
                                                                        00026100
If arg2 = '.' Then arg2 = ''                                            00026200
activity = space(arg1 arg2)                                             00026300
                                                                        00026400
SSID = arg3                                                             00026500
Select                                                                  00026600
   When SSID = 'DSNA' Then crc = '-'SSID                                00026700
   When SSID = 'DSNB' Then crc = '-'SSID                                00026800
   When SSID = 'DSNC' Then crc = '-'SSID                                00026900
   When SSID = 'DSND' Then crc = '-'SSID                                00027000
   When SSID = 'DSNY' Then crc = '-'SSID                                00027100
   When SSID = 'R3P1' Then crc = '-'SSID                                00027200
   When SSID = 'R3T1' Then crc = '-'SSID                                00027300
   When SSID = 'R3X1' Then crc = '-'SSID                                00027400
   When SSID = 'R3Y1' Then crc = '-'SSID                                00027500
   Otherwise                                                            00027600
      Call INFO 'DATABASE 2 Subsystem' SSID 'is not supported'          00027700
      Exit                                                              00027800
   End                                                                  00027900
Src.Resource = SSID                                                     00028000
                                                                        00028100
Select                                                                  00028200
   When activity = 'START' Then Do                                      00028300
      "OPER '"crc" START DB2'"                                          00028400
      End                                                               00028500
                                                                        00028600
   When activity = 'START DDF' Then Do                                  00028700
      "OPER '"crc" START DDF'"                                          00028800
      End                                                               00028900
                                                                        00029000
/* When activity = 'START SUCCESS' Then Do                              00029100
      Select                                                            00029200
         When ssid = 'DSNA' Then Do                                     00029300
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS1) TOD(*) ENABLE",         00029400
              "ACTION('EX CICS ''DSNC STRT TCICS1''')"                  00029500
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS2) TOD(*) ENABLE",         00029600
              "ACTION('EX CICS ''DSNC STRT TCICS2''')"                  00029700
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS3) TOD(*) ENABLE",         00029800
              "ACTION('EX CICS ''DSNC STRT TCICS3''')"                  00029900
            "TRAP ADD("Src.Exec"DSNCSTRTTCICS10) TOD(*) ENABLE",        00030000
              "ACTION('EX CICS ''DSNC STRT TCICS10''')"                 00030100
            End                                                         00030200
         When ssid = 'DSNB' Then Do                                     00030300
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS1) TOD(*) ENABLE",         00030400
              "ACTION('EX CICS ''DSNC STRT PCICS1''')"                  00030500
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS2) TOD(*) ENABLE",         00030600
              "ACTION('EX CICS ''DSNC STRT PCICS2''')"                  00030700
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS3) TOD(*) ENABLE",         00030800
              "ACTION('EX CICS ''DSNC STRT PCICS3''')"                  00030900
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS4) TOD(*) ENABLE",         00031000
              "ACTION('EX CICS ''DSNC STRT PCICS4''')"                  00031100
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS10) TOD(*) ENABLE",        00031200
              "ACTION('EX CICS ''DSNC STRT PCICS10''')"                 00031300
            "TRAP ADD("Src.Exec"DSNCSTRTPCICS11) TOD(*) ENABLE",        00031400
              "ACTION('EX CICS ''DSNC STRT PCICS11''')"                 00031500
            End                                                         00031600
         Otherwise                                                      00031700
         End                                                            00031800
/*    Call RCFEVENT Src.Exec, SSID, activity */                         00031900
      End */                                                            00032000
                                                                        00032100
   When activity = 'STOP' Then Do                                       00032200
      "OPER '"crc" STOP DB2'"                                           00032300
      "OPER '"crc" DISPLAY THREAD(*)'"                                  00032400
      RC = CancelDistThreads(crc)                                       00032501
      End                                                               00032600
                                                                        00032700
   When activity = 'STOP DDF' Then Do                                   00032800
      "OPER '"crc" STOP DDF'"                                           00032900
      "OPER '"crc" DISPLAY THREAD(*)'"                                  00033000
      RC = CancelDistThreads(crc)                                       00033101
      End                                                               00033300
                                                                        00033400
   When activity = 'CANCEL THREAD' Then Do                              00033500
      RC = CancelDistThreads(crc)                                       00033601
      End                                                               00033800
                                                                        00033900
   Otherwise                                                            00034000
/*%INCLUDE AO$EVENT */                                                  00034100
   End                                                                  00034200
Return                                                                  00034300
                                                                        00034400
CancelDistThreads: Procedure                                            00034501
                                                                        00034600
   Parse Upper Arg crc                                                  00034700
                                                                        00034800
   cmd = "'"crc" DIS THREAD(*) LOC(*)'"                                 00034900
                                                                        00035000
   RC = REDIRECT("line.", "*")                                          00035100
   "OPER "cmd" RESP ENDMSG(DSN9022I)"                                   00035200
   RC = REDIRECT("OFF")                                                 00035300
                                                                        00035400
   Do i = 1 to line.0                                                   00035500
      If pos('SERVER',line.i) > 0 Then Do                               00035600
         line = space(line.i)                                           00035700
         Parse Var line . . . . . . . . token .                         00035800
         "OPER '"crc" CANCEL THREAD("token")'"                          00035900
         End                                                            00036000
      End                                                               00036100
   Return 0                                                             00036200
/*%INCLUDE AO$ERROR */                                                  00037000
                                                                        00040000
