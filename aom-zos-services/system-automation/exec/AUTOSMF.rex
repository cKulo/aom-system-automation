/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00003003
/*%Copyright All Rights Reserved.  */                                   00004000
/*%Copyright Version 01.20  2008.03.11   11:14:17.246908 */             00004119
                                                                        00005000
/*%INCLUDE AO$EXC */                                                    00006003
/*%INCLUDE AO$TRACE */                                                  00006105
/*%INCLUDE AO$ARG */                                                    00007003
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009014
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009214
activity = space(arg1 arg2)                                             00009314
                                                                        00009400
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00014014
                                                                        00015000
If AOTTYPE = 'WTO' Then Do                                              00016014
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00017014
                         Else Parse Var AOTEXT msgid .                  00017114
   Select                                                               00019014
      When msgid = 'IEE351I' Then Nop                                   00020014
      When msgid = 'IEE362A' Then Call EnterDumpSYS1MANx                00020114
      When msgid = 'IEE362I' Then Call EnterDumpSYS1MANx                00020214
      When msgid = 'IEE366I' Then Call DataBeingBuffered                00020314
      When msgid = 'IEE391A' Then Call EnterDump                        00020414
      When msgid = 'IEE392I' Then Call EnterDump                        00020514
      When msgid = 'IEE979W' Then Call DataLost                         00020614
      When msgid = 'IEE985A' Then Call LastAvailableDataSet             00020714
      When msgid = 'IEE986E' Then Call UsedBufferSpace                  00020814
      Otherwise                                                         00021014
      End                                                               00022014
   End                                                                  00024014
                                                                        00024107
If AOTTYPE = 'CMD',                                                     00025014
 ! AOTTYPE = 'TOD' Then Do                                              00025114
   Select                                                               00025214
      When activity = 'START' Then Do                                   00025314
         "TRAP DEL("Src.TrapId"*)"                                      00025413
                                                                        00025507
/*                                                                      00025607
    IEE351I SMF SYS1.MAN RECORDING NOT BEING USED                       00025707
*/                                                                      00025807
         "TRAP ADD("Src.TrapId"IEE351I)",                               00025913
          "WTO('IEE351I *')",                                           00026007
          "ACTION('EX "Src.Exec"')",                                    00026107
          "LOG",                                                        00026207
          "ENABLE"                                                      00026307
/*                                                                      00026407
    IEE362A SMF ENTER DUMP FOR SYS1.MANn ON ser                         00026507
    IEE362I SMF ENTER DUMP FOR SYS1.MANn ON ser                         00026607
*/                                                                      00026707
         "TRAP ADD("Src.TrapId"IEE362)",                                00026813
          "WTO('IEE362? *')",                                           00026907
          "ACTION('EX "Src.Exec"')",                                    00027007
          "LOG",                                                        00027107
          "ENABLE"                                                      00027207
/*                                                                      00027307
    IEE366I NO SMF DATA SETS AVAILABLE                                  00027407
*/                                                                      00027507
         "TRAP ADD("Src.TrapId"IEE366I)",                               00027613
          "WTO('IEE366I *')",                                           00027707
          "ACTION('EX "Src.Exec"')",                                    00027807
          "LOG",                                                        00027907
          "ENABLE"                                                      00028007
/*                                                                      00028107
    IEE391A SMF ENTER DUMP FOR DATA SET ON VOLSER OS390B,               00028207
                    DSN=SYS1.IPO2.MAN1                                  00028307
*/                                                                      00028407
         "TRAP ADD("Src.TrapId"IEE391A)",                               00028513
          "WTO('IEE391A *')",                                           00028607
          "ACTION('EX "Src.Exec"')",                                    00028707
          "LOG",                                                        00028807
          "ENABLE"                                                      00028907
/*                                                                      00029007
    IEE392I SMF ENTER DUMP FOR DATA SET ON VOLSER OS390B,               00029107
                    DSN=SYS1.IPO2.MAN1                                  00029207
*/                                                                      00029407
         "TRAP ADD("Src.TrapId"IEE392I)",                               00029513
          "WTO('IEE392I *')",                                           00029607
          "ACTION('EX "Src.Exec"')",                                    00029707
          "LOG",                                                        00029807
          "ENABLE"                                                      00029907
/*                                                                      00030007
    IEE979W SMF DATA LOST - NO BUFFERSPACE                              00030107
*/                                                                      00030307
         "TRAP ADD("Src.TrapId"IEE979W)",                               00030413
          "WTO('IEE979W *')",                                           00030507
          "ACTION('EX "Src.Exec"')",                                    00030607
          "LOG",                                                        00030707
          "ENABLE"                                                      00030807
/*                                                                      00030907
    IEE985A SMF IS PROCESSING ITS LAST AVAILABLE DATASET                00031007
*/                                                                      00031107
         "TRAP ADD("Src.TrapId"IEE985A)",                               00031213
          "WTO('IEE985A *')",                                           00031307
          "ACTION('EX "Src.Exec"')",                                    00031407
          "LOG",                                                        00031507
          "ENABLE"                                                      00031607
/*                                                                      00031707
    IEE986E SMF HAS USED nn% OF AVAILABLE BUFFER SPACE                  00031807
*/                                                                      00031907
         "TRAP ADD("Src.TrapId"IEE986E)",                               00032013
          "WTO('IEE986E *')",                                           00032107
          "ACTION('EX "Src.Exec"')",                                    00032207
          "LOG",                                                        00032307
          "ENABLE"                                                      00032407
                                                                        00032507
         "TRAP ADD("Src.TrapId"ISMF)",                                  00032613
          "TOD(24:00:00)",                                              00032707
          "INTERVAL(24:00:00)",                                         00032807
          "ACTION('OPER ''I SMF''')",                                   00032907
          "LOG",                                                        00033007
          "ENABLE"                                                      00033107
                                                                        00033211
         RSV.SMF.SwitchDate = ''                                        00033311
         RC = SHARVGET("SYSTEM","RSV.SMF.")                             00033414
         If RSV.SMF.SwitchDate >< date('S') Then Do                     00033514
            "OPER 'I SMF'"                                              00033611
            End                                                         00033714
         End                                                            00033814
                                                                        00033907
      When activity = 'STOP' Then Do                                    00034014
         "TRAP DEL("Src.TrapId"*)"                                      00034113
         End                                                            00034214
                                                                        00034307
      When activity = '' Then Do                                        00034414
         Call DisplaySMFandDump                                         00034514
         End                                                            00034614
                                                                        00034708
      Otherwise                                                         00034814
      End                                                               00034914
   End                                                                  00035014
                                                                        00035108
Return                                                                  00035214
                                                                        00035308
                                                                        00035408
EnterDumpSYS1MANx: Procedure Expose Src. aotext aosid                   00035519
/*                                                                      00035608
   IEE362A SMF ENTER DUMP FOR SYS1.MAN1 ON OS390C                       00035708
   IEE362I SMF ENTER DUMP FOR SYS1.MAN1 ON OS390C                       00035808
*/                                                                      00035908
   Parse Var AOTEXT msgid "SMF ENTER DUMP FOR SYS1.MAN" man " ON" ser   00036014
   "OPER 'RO "aosid",S SMFDUMP,MAN="man"'"                              00036108
   Call SetSwitchDate                                                   00036214
   Return                                                               00036314
                                                                        00036408
                                                                        00036508
SetSwitchDate: Procedure                                                00036614
   RSV.SMF.SwitchDate = date('S')                                       00036714
   RC = SHARVPUT("SYSTEM","RSV.SMF.","CKPT")                            00036814
   Return                                                               00036914
                                                                        00037011
                                                                        00037111
EnterDump: Procedure Expose Src. aotext aosid                           00037219
/*                                                                      00037311
   IEE391A SMF ENTER DUMP FOR DATA SET ON VOLSER OS390B,                00037410
                   DSN=SYS1.IPO2.MAN2                                   00037510
   IEE392I SMF ENTER DUMP FOR DATA SET ON VOLSER OS390C, DSN=           00037610
                   SYS1.IPO3.MAN1                                       00037710
*/                                                                      00037810
   mlwto = GLBVGET('AOTXT#')                                            00037910
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00038014
      ret = GLBVGET('AOTXT'i)                                           00038110
      AOTEXT = AOTEXT !! value('AOTXT'i)                                00038214
      End                                                               00038314
                                                                        00038410
   Parse Var AOTEXT msgid . "VOLSER" ser "," . "DSN=" dsn .             00038514
   "OPER 'RO "aosid",S SMFDUMP,MAN="dsn"'"                              00038610
   Call SetSwitchDate                                                   00038714
   Return                                                               00038814
                                                                        00038910
                                                                        00039010
LastAvailableDataSet: Procedure Expose Src. aotext aosid                00039119
/*                                                                      00039210
   IEE985A SMF IS PROCESSING ITS LAST AVAILABLE DATASET                 00039310
*/                                                                      00039410
   Call DisplaySMFandDump                                               00039514
   Return                                                               00039614
                                                                        00039710
                                                                        00039810
DataBeingBuffered: Procedure Expose Src. aotext aosid                   00039919
/*                                                                      00040010
IEE366I NO SMF DATA SETS AVAILABLE--DATA BEING BUFFERED TIME=00:00:02   00040110
*/                                                                      00040210
   Call DisplaySMFandDump                                               00040814
   Return                                                               00041014
                                                                        00041110
                                                                        00041210
UsedBufferSpace: Procedure Expose Src. aotext aosid                     00041319
/*                                                                      00041410
   IEE986E SMF HAS USED    37% OF AVAILABLE BUFFER SPACE                00041510
*/                                                                      00041610
   Return                                                               00041714
                                                                        00041810
                                                                        00041910
DataLost: Procedure Expose Src. aotext aosid                            00042019
   Return                                                               00042114
                                                                        00042210
                                                                        00042310
DisplaySMFandDump: Procedure Expose Src. aosid                          00042419
                                                                        00042510
/*                                                                      00042615
D SMF                                                                   00042715
IEE974I 08.59.49 SMF DATA SETS 917                                      00042815
          NAME                VOLSER SIZE(BLKS) %FULL  STATUS           00042915
        P-OS.IPO2.MAN1        OS390B     72000    19  ACTIVE            00043015
        S-OS.IPO2.MAN2        OS390B     72000     0  ALTERNATE         00043115
        S-OS.IPO2.MAN3        OS390B     18000     0  ALTERNATE         00043215
D SMF                                                                   00043315
IEE366I NO SMF DATA SETS AVAILABLE--DATA BEING BUFFERED TIME=08.39.30   00043415
*/                                                                      00043515
  "TRAP DISABLE("Src.TrapId"IEE366I)"                                   00043617
   If active('JES3') Then Do                                            00043816
      RC = REDIRECT("line.", "*")                                       00043916
      "OPER 'RO "aosid",D SMF' RESP"                                    00044016
      Do l = 1 to line.0                                                00044116
         If l = 1 Then Do                                               00044216
            Parse Var Line.l msgid .                                    00044316
            If msgid = "IEE366I" Then Do                                00044416
               "OPER 'RO "aosid",SET SMF="RxIPA('SMF')"'"               00044516
               End                                                      00044616
            If msgid = "IEE974I" Then l = min(3, line.0)                00044716
            End                                                         00044816
         Parse Var line.l type '-' dsn ser blks used status             00044916
         If status = 'DUMP REQUIRED' Then,                              00045016
            "OPER 'RO "aosid",S SMFDUMP,MAN="dsn"'"                     00045116
         End                                                            00045216
      End                                                               00045316
  "TRAP ENABLE("Src.TrapId"IEE366I)"                                    00045417
   Return                                                               00045516
                                                                        00045616
/*%INCLUDE AO$ERROR */                                                  00046010
                                                                        00050007
