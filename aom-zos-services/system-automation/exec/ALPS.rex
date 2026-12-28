/* Rexx */                                                              00010009
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.24  2009.02.09   10:53:29.168347 */             00031023
/*                                                                      00040000
<help>                                                                  00041000
                                                                        00042000
   ALPS                                                                 00043000
                                                                        00044000
   designed for AO/Batch from System Automation, by Christian Kulovits  00045000
                                                                        00046000
                                                                        00047000
   Use ALPS to verify availability of the ALPS application.             00048000
                                                                        00049100
   Input:                                                               00049200
     activity cicsid                                                    00049300
                                                                        00049400
     activity                                                           00049500
        START .                                                         00049600
        STOP  .                                                         00049700
        TEST  APPL                                                      00049800
                                                                        00050000
     cicsid      e.g: CICSP5, PCICS5, P5                                00050100
                                                                        00051000
     mfg Kulovits/ITSOC                                                 00052513
                                                                        00052600
</help>                                                                 00052700
*/                                                                      00052800
/*%INCLUDE AO$EXC */                                                    00052900
/*%INCLUDE AO$TRACE */                                                  00053000
/*%INCLUDE AO$ARG */                                                    00054000
                                                                        00055000
Parse Upper Var Arg arg1 arg2 arg3 arg4                                 00056000
                                                                        00057000
If arg2 = '.' Then arg2 = ''                                            00058000
activity = space(arg1 arg2)                                             00059000
                                                                        00060000
Call SYSVGET 'AOSYSID'                                                  00070000
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00080000
                                                                        00090000
If aottype = 'WTO' Then Do                                              00100000
                                                                        00110000
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00120000
   RC = enqueue('AFOPER',Src.Exec!!CICSId,'STEP','EXCL','WAIT',30)      00130000
   If RC = 100 Then Do                                                  00140000
      Queue '++' Src.Exec 'Enqueue timout expired, exec terminating'    00150000
      Exit                                                              00160000
      End                                                               00170000
                                                                        00180000
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00181000
                         Else Parse Var AOTEXT msgid .                  00182000
   If left(msgid,1) = '+' Then msgid = substr(msgid,2)                  00183000
   Select                                                               00184000
/*    When msgid = 'DFHSI1572'  Then Call .... */                       00185000
      When msgid = 'DFHSI1572'  Then Nop                                00186000
      Otherwise                                                         00187000
      End                                                               00188000
   End                                                                  00189000
                                                                        00190000
If aottype = 'CMD',                                                     00200000
 ! aottype = 'TOD' Then Do                                              00210000
                                                                        00220000
   MAXCC = 0                                                            00230000
                                                                        00240000
   If activity >< '?',                                                  00250000
    & activity >< 'HELP' Then Do                                        00260000
      If arg3 = '' Then Do                                              00270000
         Queue '++' Src.Exec 'Missing CICS System Name'                 00280000
         MAXCC = 8                                                      00281000
         End                                                            00282000
      Src.Resource = arg3                                               00283000
      CicsId = arg3                                                     00284000
                                                                        00285000
      End                                                               00289400
                                                                        00289500
   If MAXCC = 0 Then Do                                                 00289600
      Msg.0 = 0                                                         00289700
      Select                                                            00289800
/*%INCLUDE AO$HELP */                                                   00289900
         When activity = 'START' Then Do                                00290000
            "TRAP DEL("Src.TrapId!!CICSId"*)"                           00300000
                                                                        00300100
            "TRAP ADD("Src.TrapId!!CICSId"TESTAPPL)",                   00301000
             "TOD(04:30:00) INTERVAL(24:00:00)",                        00302023
             "ACTION('EXEC "Src.Exec" ''TEST APPL "CICSId"''')",        00303006
             "LOG",                                                     00304000
             "ENABLE"                                                   00305000
            "TRAP ADD("Src.TrapId!!CicsId"TESTAPPLAGAIN)",              00305121
             "TOD(05:00:00) INTERVAL(00:30:00)",                        00305223
             "ACTION('EXEC "Src.Exec" ''TEST APPL "CicsId"''')",        00305321
             "LOG",                                                     00305421
             "DISABLE"                                                  00305521
                                                                        00306000
/*                                                                      00306114
   Ab J„nner 2006 ist der Link zu START nicht mehr in Verwendung!       00306214
   KCH 2006.01.09                                                       00306314
                                                                        00306414
            "TRAP ADD("Src.TrapId!!CICSId"TESTSTARTLINK)",              00307005
             "TOD(00:20:00) INTERVAL(00:20:00)",                        00308005
             "ACTION('EXEC "Src.Exec" ''TEST STARTLINK "CICSId"''')",   00309006
             "LOG",                                                     00309105
             "ENABLE" */                                                00309214
                                                                        00309305
            End                                                         00310000
                                                                        00320000
         When activity = 'TEST APPL' Then Do                            00330000
            Parse Value ZCICS(CicsId),                                  00331000
                   With RC CicsEnv CicsJob CicsSys CicsStat CicsAppl .  00332012
            E = Src.Exec':  ('CicsAppl') '                              00332116
            If CicsStat >< 'ACTIVE' Then Do                             00333000
               Queue CicsId 'status' CicsStat,                          00334000
                    'is not valid for requested Function'               00335000
               MAXCC = 4                                                00336000
               Call qMsg E CicsAppl 'is' CicsStat                       00336215
               Call qMsg E 'ALPS availability checking failed !!'       00336315
               Call WriteMsg                                            00336716
               Call WriteErrorMsg                                       00336816
               Call WriteSM7Msg '1', 'ONCALL-AV'                        00336917
               End                                                      00338000
            Else Call TestApplPovi                                      00340015
            If MAXCC > 0 Then TrapMode = 'EN'                           00340222
                         Else TrapMode = 'DIS'                          00346122
            "TRAP "TrapMode"ABLE("Src.TrapId!!CicsId"TESTAPPLAGAIN)"    00346222
            End                                                         00347015
                                                                        00360000
         When activity = 'TEST SM7MVS' Then Do                          00360120
            MAXCC = 4                                                   00360819
            Call qMsg "This is a SM7 Test from System Automations"      00360919
            Call WriteMsg                                               00361119
            Call WriteErrorMsg                                          00361219
            Call WriteSM7Msg '1', 'ONCALL-MVS'                          00361319
            End                                                         00361419
                                                                        00362519
         When activity = 'TEST SM7AV' Then Do                           00362620
            MAXCC = 4                                                   00362720
            Call qMsg "This is a SM7 Test from System Automations"      00362820
            Call WriteMsg                                               00362920
            Call WriteErrorMsg                                          00363020
            Call WriteSM7Msg '1', 'ONCALL-AV'                           00363120
            End                                                         00363220
                                                                        00363320
         When activity = 'TEST STARTLINK' Then Do                       00363420
            Parse Value ZCICS(CicsId),                                  00363520
                   With RC CicsEnv CicsJob CicsSys CicsStat CicsAppl .  00363620
            If CicsStat = 'ACTIVE' Then Call TestStartLinkPovi          00364005
            End                                                         00369105
                                                                        00369205
         When activity = 'STOP' Then Do                                 00370000
            "TRAP DEL("Src.TrapId!!CICSId"*)"                           00380000
            End                                                         00390000
                                                                        00400000
         Otherwise                                                      00450000
/*%INCLUDE AO$EVENT */                                                  00460000
         End                                                            00470000
      End                                                               00480000
   End                                                                  00490000
                                                                        00500000
If Src.Mode = 'COMMAND' Then Do                                         00510000
/*%INCLUDE AO$INFO */                                                   00520000
   End                                                                  00530000
Return MAXCC                                                            00540000
                                                                        00550000
                                                                        00560000
TestApplPovi:                                                           00570000
                                                                        00580000
   MAXCC = 0                                                            00590000
   RC = POVISEL(CicsEnv, CicsAppl)                                      00610012
   If RC = 0 Then Do                                                    00620000
      Call POVIKEY 'CLEAR'                                              00630000
      Call POVITYPE 'HOME', 'ALPS'                                      00640000
      Call POVIKEY 'ENTER'                                              00650000
      Token = 'AUSTRIAN LEISURE PRODUCT SYSTEM'                         00651000
      If pos(Token,translate(POVILINE(,3))) > 0 Then Do                 00660000
         Call POVITYPE 'FIELD# 1', '*'                                  00670000
         Call POVITYPE 'FIELD# 2', 'AFO'                                00671000
         Call POVITYPE 'FIELD# 3', 'AFO1'                               00672000
         Call POVIKEY 'ENTER'                                           00680000
         Token = 'G E N E R A L - S E L E C T I O N'                    00681000
         If pos(Token, translate(POVILINE(,3))) > 0 Then Do             00720000
            Call qMsg E 'ALPS availability checking complete, all OK'   00730000
            MAXCC = 0                                                   00740000
            End                                                         00750000
         Else Do                                                        00760000
            Call qBuffer                                                00770000
            Call qMsg E 'ALPS availability checking failed !!'          00780000
            MAXCC = 8                                                   00790000
            End                                                         00800000
                                                                        00810000
         Call POVIKEY 'PF12'                                            00830000
         End                                                            00840000
      Else Do                                                           00850000
         Call qBuffer                                                   00851000
         Call qMsg E 'ALPS panel match failed'                          00852000
         MAXCC = 8                                                      00853000
         End                                                            00890000
                                                                        00900000
      Call POVIKEY 'CLEAR'                                              00910000
      Call POVITYPE 'HERE','CESF LOGO'                                  00920000
      Call POVIKEY 'ENTER'                                              00930000
      "WAIT SECONDS(2)"                                                 00940000
      Call POVIEND                                                      00950000
      End                                                               00960000
   Else Do                                                              00970000
      MAXCC = RC                                                        00980000
      Call qBuffer                                                      00980110
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       00981004
      End                                                               01000000
                                                                        01010000
   Call WriteMsg                                                        01020000
   If MAXCC > 0 Then Do                                                 01030018
      Call WriteErrorMsg                                                01031018
      Call WriteSM7Msg '1', 'D2_ALPS'                                   01032023
      End                                                               01033018
   Return                                                               01040000
                                                                        01050000
                                                                        01060000
TestStartLinkPovi:                                                      01070005
                                                                        01080005
   MAXCC = 0                                                            01090005
   E = Src.Exec':  ('CicsAppl') '                                       01100005
   RC = POVISEL(CicsEnv, CicsAppl)                                      01110012
   If RC = 0 Then Do                                                    01120005
      Call POVIKEY 'CLEAR'                                              01130005
      Call POVITYPE 'HOME', 'CEMT I TERM(ST*)'                          01140005
      Call POVIKEY 'ENTER'                                              01150005
      If pos('STATUS:',POVILINE(,2)) > 0 Then Do                        01170005
         If CEMTMessages() = 0 Then Call CEMTSetTerm                    01171005
         Call POVIKEY 'PF3'                                             01330005
         End                                                            01340005
      Else Do                                                           01350005
         Call qBuffer                                                   01360005
         Call qMsg E 'CEMT panel match failed'                          01370005
         MAXCC = 8                                                      01380005
         End                                                            01390005
                                                                        01400005
      Call POVIKEY 'CLEAR'                                              01410005
      Call POVITYPE 'HERE','CESF LOGO'                                  01420005
      Call POVIKEY 'ENTER'                                              01430005
      "WAIT SECONDS(2)"                                                 01440005
      Call POVIEND                                                      01450005
      End                                                               01460005
   Else Do                                                              01470005
      MAXCC = RC                                                        01480005
      Call qBuffer                                                      01481010
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       01490005
      End                                                               01500005
                                                                        01510005
   Call WriteMsg                                                        01520005
   If MAXCC > 0 Then Call WriteErrorMsg                                 01530005
   Return                                                               01540005
                                                                        01550005
                                                                        01560005
CEMTSetTerm:                                                            01561005
   Do Until(LastScreen = 'N')                                           01561205
      LastScreen = 'Y'                                                  01561305
      Enter = 'N'                                                       01561405
      Do l = 3 to 19 by 2 Until(LastScreen = 'N')                       01561505
         LINE.l = POVILINE(,l)                                          01561605
         If pos(' Ter(',LINE.l) > 0 Then Do                             01561705
            If l = 3 Then,                                              01561805
            If substr(LINE.l,2,1) = '+' Then Iterate                    01561905
            n = l + 1                                                   01562005
            LINE.n = POVILINE(,n)                                       01562105
            If pos('Acq Cre',LINE.n) = 0 Then Do                        01562205
               Call qMsg E strip(LINE.l,'T')                            01562305
               Call qMsg E strip(LINE.n,'T')                            01562405
               act = ''                                                 01562505
               If substr(LINE.n,21,3) >< 'Acq' Then Do                  01562605
                  Call POVITYPE 'ROW' n 'COL 21','ACQ'                  01562705
                  act = ' Acq'                                          01562805
                  End                                                   01562905
               If substr(LINE.n,25,3) >< 'Cre' Then Do                  01563005
                  Call POVITYPE 'ROW' n 'COL 25','CRE'                  01563105
                  act = act 'Cre'                                       01563205
                  End                                                   01563305
               Call qMsg E "      being set to" act                     01563405
               Enter = 'Y'                                              01563605
               End                                                      01563705
            If l = 19 Then,                                             01563805
            If substr(LINE.l,2,1) = '+' Then LastScreen = 'N'           01563905
            End                                                         01564105
         Else LastScreen = 'Y'                                          01564205
         End                                                            01564305
                                                                        01564405
      If Enter = 'Y' Then Do                                            01564505
         Call POVIKEY 'ENTER'                                           01564605
         Do l = 3 to 19 by 2                                            01564705
            LINE.l = strip(POVILINE(,l),'T')                            01564805
            If pos(' Ter(',LINE.l) > 0 Then Do                          01564905
               If l = 3 Then,                                           01565005
               If substr(LINE.l,2,1) = '+' Then Iterate                 01565105
               If length(LINE.l) > 50 Then Do                           01565205
                  Call qMsg E LINE.l                                    01565305
                  Call qMsg E POVILINE(,l+1)                            01565705
                  End                                                   01565905
               End                                                      01566005
            End                                                         01566105
         End                                                            01566205
                                                                        01566305
      If LastScreen = 'Y' Then Leave                                    01566405
      Call POVIKEY 'PF11'                                               01566505
      End                                                               01566605
   Return                                                               01566705
                                                                        01566805
                                                                        01566905
CEMTMessages:                                                           01567005
   LINE.21 = POVILINE(,21)                                              01567105
   If pos('MESSAGES:',LINE.21) > 0 Then Do                              01567205
      Call POVIKEY 'PF9'                                                01567305
      Call qBuffer                                                      01567405
      Call qMsg E 'CEMT command failed'                                 01567505
      MAXCC = 8                                                         01567605
      Call POVIKEY 'ENTER'                                              01567705
      RC = 8                                                            01568005
      End                                                               01569005
   Else Do                                                              01569105
      If LINE.21 >< '' Then Call qMsg E LINE.21                         01569205
      RC = 0                                                            01569305
      End                                                               01569405
                                                                        01569505
   LINE.23 = POVILINE(,23)                                              01569605
   If pos('ERROR',LINE.23) > 0 Then Do                                  01569705
      Call qBuffer                                                      01569905
      Call qMsg E 'CEMT command failed'                                 01570005
      MAXCC = 8                                                         01570105
      RC = 8                                                            01570305
      End                                                               01570405
   Return RC                                                            01570905
                                                                        01571005
                                                                        01571105
/*%INCLUDE AO$BTCH */                                                   01572005
/*%INCLUDE AO$ERROR */                                                  01580000
                                                                        01590000
