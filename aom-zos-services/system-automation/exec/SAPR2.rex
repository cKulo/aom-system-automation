/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.18  2005.09.13   09:04:10.341645 */             00031018
/*                                                                      00040001
<help>                                                                  00041001
                                                                        00041106
   SAPR2                                                                00041406
                                                                        00041606
   designed for AO/Batch from System Automation, by Christian Kulovits  00041706
                                                                        00041906
                                                                        00042006
   Use SAPR2 to start and stop SAP R2 CICS instances or to              00042106
   start SAP R2 batch input processing.                                 00042210
                                                                        00042306
   Input:                                                               00042406
     activity  cicsid  parameter  MODE(mode)                            00042506
                                                                        00042606
     activity                                                           00043009
        START .        synonym for "START LONG"                         00043209
        START LONG     D1SI START, D1SI VSTR                            00043309
        START SHORT    D1SI START                                       00043409
        STOP  .        synonym for "STOP LONG"                          00043609
        STOP  LONG     D1SI VSTP, D1SI STOP                             00043709
        STOP  SHORT    D1SI VSTP                                        00043809
        RUN   .        executes parameter                               00044009
                                                                        00044109
     cicsid      e.g: CICST1, TCICS1, T1                                00044209
     parameter   required for activity "RUN ."                          00044309
     mode        CONSOLE or POVI, default is POVI                       00044409
                                                                        00044506
                                                                        00044606
   Usage from console:                                                  00044706
                                                                        00044806
     subsys EXEC SAPR2 'START . T1'                                     00044906
     subsys EXEC SAPR2 'START SHORT T1 MODE(POVI)'                      00045006
     subsys EXEC    'RUN . T1 D1SI SBDC MODE(CONSOLE)'                  00045106
                                                                        00045206
         where subsys is the Subsystem name of the AF/Operator          00045306
         address space where you want the command to execute.           00045406
                                                                        00045606
   Usage from AOMBTCH:                                                  00045706
                                                                        00045806
     EXEC SAPR2 'START . T1'                                            00045906
     EXEC SAPR2 'START SHORT T1 MODE(POVI)'                             00046006
     EXEC       'RUN . T1 D1SI SBDC MODE(CONSOLE)'                      00046106
                                                                        00046206
                                                                        00046306
     mfg Kulovits/ITSOC                                                 00046417
                                                                        00046506
</help>                                                                 00046606
*/                                                                      00046706
/*%INCLUDE AO$EXC */                                                    00046806
/*%INCLUDE AO$TRACE */                                                  00046906
/*%INCLUDE AO$ARG */                                                    00047001
                                                                        00048001
Parse Upper Var Arg arg1 arg2 arg3 arg4                                 00049001
                                                                        00050001
If arg2 = '.' Then arg2 = ''                                            00051001
activity = space(arg1 arg2)                                             00052002
                                                                        00052202
Call SYSVGET 'AOSYSID'                                                  00052306
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOSID'                               00052406
                                                                        00052506
MAXCC = 0                                                               00052611
                                                                        00052711
If aottype = 'WTO' Then Do                                              00110001
                                                                        00120001
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00130001
   RC = enqueue('AFOPER',Src.Exec!!CICSId,'STEP','EXCL','WAIT',30)      00140001
   If RC = 100 Then Do                                                  00150001
      Queue '++' Src.Exec 'Enqueue timout expired, exec terminating'    00160001
      Exit 16                                                           00170001
      End                                                               00180001
                                                                        00181001
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00182001
                         Else Parse Var AOTEXT msgid .                  00183001
   If left(msgid,1) = '+' Then msgid = substr(msgid,2)                  00184001
   Select                                                               00185001
/*    When msgid = 'DFHSI1572'  Then Call .... */                       00186001
      When msgid = 'DFHSI1572'  Then Nop                                00187001
      Otherwise                                                         00188001
      End                                                               00189001
   End                                                                  00190001
                                                                        00200001
If aottype = 'CMD',                                                     00210001
 ! aottype = 'TOD' Then Do                                              00220001
                                                                        00230001
   Parse Var arg4 arg4 'MODE(' ProcMode ')'                             00230106
   Select                                                               00230206
      When abbrev('POVI',ProcMode) Then ProcMode = 'Povi'               00230306
      When abbrev('CONSOLE',ProcMode) Then ProcMode = 'Console'         00230406
      Otherwise                                                         00230506
      ProcMode = 'Povi'                                                 00230606
      End                                                               00230706
                                                                        00230806
   If activity >< '?',                                                  00231206
    & activity >< 'HELP' Then Do                                        00231306
      If arg3 = '' Then Do                                              00231406
         Queue '++' Src.Exec 'Missing CICS System Name'                 00231506
         MAXCC = 8                                                      00231606
         End                                                            00231706
      Src.Resource = arg3                                               00231906
      CicsId = arg3                                                     00232006
                                                                        00232106
      Parse Value ZCICS(CicsId),                                        00232206
             With RC CicsEnv CicsJob CicsSys CicsStat CicsAppl .        00232316
      If CicsStat >< 'ACTIVE' Then Do                                   00232406
         Queue CicsId 'status' CicsStat,                                00232506
              'is not valid for requested Function'                     00232606
         MAXCC = 4                                                      00232706
         End                                                            00232806
      End                                                               00232906
                                                                        00233006
   If MAXCC = 0 Then Do                                                 00233106
      SAP.504 = 'SAPTHCI 504:' /* DAS SAP-SYSTEM IST GESCHLOSSEN */     00233206
      SAP.509 = 'SAPTHCI 509:' /* D1SI VSTP: VERBUCHUNG GESTOPPT */     00233306
      SAP.518 = 'SAPTHCI 518:' /* BATCH INPUT GESTARTET */              00233406
      SAP.540 = 'SAPTHCI 540:' /* DAS SAP-SYSTEM IST INITIALISIERT */   00234006
      SAP.548 = 'SAPTHCI 548:' /* DAS SAP-SYSTEM IST NICHT GESCHLOSSEN*/00235006
      SAP.549 = 'SAPTHCI 549:' /* D1SI VSTR: VERBUCHUNG GESTARTET */    00235106
                                                                        00236006
      Msg.0 = 0                                                         00237006
                                                                        00238006
      Select                                                            00240006
/*%INCLUDE AO$HELP */                                                   00250006
         When activity = 'START',                                       00260006
            ! activity = 'START LONG' Then Do                           00270006
            Interpret "Call StartSAP"ProcMode "'L'"                     00280006
            End                                                         00308006
                                                                        00309006
         When activity = 'START SHORT' Then Do                          00309106
            Interpret "Call StartSAP"ProcMode "'S'"                     00309206
            End                                                         00309306
                                                                        00309406
         When activity = 'STOP',                                        00309506
            ! activity = 'STOP LONG' Then Do                            00309606
            Interpret "Call StopSAP"ProcMode "'L'"                      00309706
            End                                                         00309806
                                                                        00350006
         When activity = 'STOP SHORT' Then Do                           00350106
            Interpret "Call StopSAP"ProcMode "'S'"                      00350306
            End                                                         00350406
                                                                        00350506
         When activity = 'RUN' Then Do                                  00351006
            Interpret "Call StartSAPBatch"ProcMode' strip(arg4)'        00352106
            End                                                         00353006
                                                                        00359506
         Otherwise                                                      00360006
/*%INCLUDE AO$EVENT */                                                  00370006
         End                                                            00380006
      End                                                               00390006
   End                                                                  00391006
                                                                        00392006
If Src.Mode = 'COMMAND' Then Do                                         00400006
/*%INCLUDE AO$INFO */                                                   00410006
   End                                                                  00420006
Return MAXCC                                                            00430001
                                                                        00440001
                                                                        00450001
StartSAPPovi:                                                           00460002
                                                                        00470001
   Parse Arg SAPm                                                       00480003
                                                                        00490003
   MAXCC = 0                                                            00510006
   E = Src.Exec':  ('CicsAppl') '                                       00520013
   Command = 'D1SI START'                                               00520101
                                                                        00521001
   RC = POVISEL(CicsEnv, CicsAppl)                                      00530016
   If RC = 0 Then Do                                                    00590001
      Do 2                                                              00591001
         Call qMsg                                                      00593004
         Call qMsg E 'Running now tran' Command                         00594004
         Call POVIKEY 'CLEAR'                                           00600001
         Call POVITYPE 'HOME', Command                                  00610001
         Buffer = POVIKEY('ENTER')                                      00620002
         Token = strip(POVILINE(Buffer,1),'T')                          00631004
         If pos(SAP.548,translate(Token)) = 0 Then Leave                00640504
         Call qMsg E Token                                              00641004
         Call qMsg E Command 'failed, retry ....'                       00643004
         Command = 'D1SI'                                               00643101
         End                                                            00644001
                                                                        00644301
      If pos(SAP.540,translate(Token)) > 0 Then Do                      00644504
         Call qMsg E Token                                              00644704
         MAXCC = 0                                                      00644901
         End                                                            00645001
      Else Do                                                           00645101
         Call qBuffer                                                   00645204
         Call qMsg E Command 'was not successful'                       00646304
         MAXCC = 8                                                      00646504
         End                                                            00646604
                                                                        00646704
      If SAPm = 'L' Then Do                                             00646804
         Command = 'D1SI VSTR'                                          00646904
         Call qMsg                                                      00647004
         Call qMsg E 'Running now tran' Command                         00647104
         Call POVIKEY 'CLEAR'                                           00647204
         Call POVITYPE 'HOME', Command                                  00647304
         Buffer = POVIKEY('ENTER')                                      00647404
         Token = strip(POVILINE(Buffer,1),'T')                          00647504
         If pos(SAP.549,translate(Token)) > 0 Then Do                   00647604
            Call qMsg E Token                                           00647704
            MAXCC = max(MAXCC, 0)                                       00647906
            End                                                         00648003
         Else Do                                                        00648103
            Call qBuffer                                                00648204
            Call qMsg E Command 'was not successful'                    00648304
            MAXCC = 8                                                   00648503
            End                                                         00648603
         End                                                            00648703
                                                                        00649001
      Call POVIKEY 'CLEAR'                                              00850001
      Call POVITYPE 'HERE','CESF LOGO'                                  00860001
      Call POVIKEY 'ENTER'                                              00870001
      "WAIT SECONDS(2)"                                                 00880001
      Call POVIEND                                                      00890001
      End                                                               00900001
                                                                        00901001
   Else Do                                                              00910001
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       00920104
      MAXCC = 8                                                         00920401
      End                                                               00940001
                                                                        00950001
   Call WriteMsg                                                        00950106
   If MAXCC > 0 Then Call WriteErrorMsg                                 00951006
   Return                                                               00960001
                                                                        00970001
                                                                        00980001
StartSAPConsole:                                                        00980102
                                                                        00980202
   Parse Arg SAPm                                                       00980303
                                                                        00980403
   If CicsSys >< AOSYSID Then Do                                        00980502
      Queue CicsId 'is running on system' CicsSys                       00980602
      Return 8                                                          00980702
      End                                                               00980802
                                                                        00980902
   MAXCC = 0                                                            00981006
   E = Src.Exec':  ('CicsAppl') '                                       00981113
   Command = 'D1SI START'                                               00981302
                                                                        00981402
   Do 2                                                                 00981502
      Call qMsg                                                         00981604
      Call qMsg E 'Running now tran' Command                            00981704
                                                                        00981806
      "WAIT WTO('+* SAPTHCI 540: *',",                                  00982602
               "'+* SAPTHCI 548: *',",                                  00982702
               "'+DFHAC2001 *',",                                       00982802
               "'+DFHAC2002 *',",                                       00982912
               "'+DFHAC2015 *')",                                       00983012
           "AFTER('OPER ''F "CicsJob","Command"'' RESP')",              00983112
           "JOBNAME("CicsJob")",                                        00983212
           "SECONDS(120)"                                               00983312
                                                                        00983502
      Call CopyWaitVars 0                                               00983604
      RC = GLBVGET('AOCASE')                                            00985704
      Select                                                            00985804
         When AOCASE=1 Then MAXCC = 0                                   00985906
         When AOCASE=2 Then Do                                          00986504
            Call qMsg E Command 'failed, retry ....'                    00986604
            Command = 'D1SI'                                            00986704
            Iterate                                                     00986804
            End                                                         00986904
         Otherwise                                                      00989502
         If AOCASE = 11 Then Call qMsg E 'Timeout occured'              00989604
         MAXCC = 8                                                      00990202
         End                                                            00990302
      Leave                                                             00991002
      End                                                               00993102
                                                                        00993203
   If SAPm = 'L' Then Do                                                00993303
      Command = 'D1SI VSTR'                                             00993403
      Call qMsg                                                         00993604
      Call qMsg E 'Running now tran' Command                            00993704
                                                                        00993806
      "WAIT WTO('+* SAPTHCI 549: *',",                                  00993903
               "'+* SAPTHCI 504: *',",                                  00994003
               "'+DFHAC2001 *',",                                       00994103
               "'+DFHAC2002 *',",                                       00994212
               "'+DFHAC2015 *')",                                       00994312
           "AFTER('OPER ''F "CicsJob","Command"'' RESP')",              00994412
           "JOBNAME("CicsJob")",                                        00994512
           "SECONDS(120)"                                               00994612
                                                                        00994712
      Call CopyWaitVars 0                                               00994812
      RC = GLBVGET('AOCASE')                                            00995703
      Select                                                            00995803
         When AOCASE=1 Then MAXCC = max(MAXCC, 0)                       00995906
         Otherwise                                                      00996504
         If AOCASE = 11 Then Call qMsg E 'Timeout occured'              00996604
         MAXCC = 8                                                      00997204
         End                                                            00997304
      End                                                               00998103
                                                                        00998206
   Call WriteMsg                                                        00998306
   If MAXCC > 0 Then Call WriteErrorMsg                                 00998406
   Return                                                               00998602
                                                                        00998702
                                                                        00998802
StopSAPPovi:                                                            00998902
                                                                        00999003
   Parse Arg SAPm                                                       00999103
                                                                        00999203
   MAXCC = 0                                                            00999306
   E = Src.Exec':  ('CicsAppl') '                                       00999413
   Command = 'D1SI VSTP'                                                00999602
                                                                        00999702
   RC = POVISEL(CicsEnv, CicsAppl)                                      00999816
   If RC = 0 Then Do                                                    00999902
      Call qMsg ' '                                                     01000004
      Call qMsg E 'Running now tran' Command                            01000104
      Call POVIKEY 'CLEAR'                                              01000202
      Call POVITYPE 'HOME', Command                                     01000302
      Buffer = POVIKEY('ENTER')                                         01000402
      Token = strip(POVILINE(Buffer,1),'T')                             01000504
      If pos(SAP.504,translate(Token)) > 0,                             01000604
       ! pos(SAP.509,translate(Token)) > 0 Then Do                      01000704
         Call qMsg E Token                                              01000804
         MAXCC = 0                                                      01000902
         End                                                            01001002
      Else Do                                                           01001102
         Call qBuffer                                                   01001204
         Call qMsg E Command 'was not successful'                       01001304
         MAXCC = 8                                                      01001402
         End                                                            01001502
                                                                        01001602
      If SAPm = 'L' Then Do                                             01001703
         "WAIT SECONDS(4)"                                              01001818
         Command = 'D1SI STOP'                                          01001903
         Call qMsg                                                      01002004
         Call qMsg E 'Running now tran' Command                         01002104
         Call POVIKEY 'CLEAR'                                           01002203
         Call POVITYPE 'HOME', Command                                  01002303
         Buffer = POVIKEY('ENTER')                                      01002403
         Token = strip(POVILINE(Buffer,1),'T')                          01002504
         If pos(SAP.504,translate(Token)) > 0 Then Do                   01002604
            Call qMsg E Token                                           01002704
            MAXCC = max(MAXCC, 0)                                       01002806
            End                                                         01002903
         Else Do                                                        01003003
            Call qBuffer                                                01003104
            Call qMsg E Command 'was not successful'                    01003204
            MAXCC = 8                                                   01003303
            End                                                         01003403
         End                                                            01003503
                                                                        01003603
      Call POVIKEY 'CLEAR'                                              01003702
      Call POVITYPE 'HERE','CESF LOGO'                                  01003802
      Call POVIKEY 'ENTER'                                              01003902
      "WAIT SECONDS(2)"                                                 01004002
      Call POVIEND                                                      01004102
      End                                                               01004202
                                                                        01004302
   Else Do                                                              01004402
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       01004504
      MAXCC = 8                                                         01004702
      End                                                               01004802
                                                                        01004906
   Call WriteMsg                                                        01005006
   If MAXCC > 0 Then Call WriteErrorMsg                                 01005106
   Return                                                               01005302
                                                                        01005402
                                                                        01005502
StopSAPConsole:                                                         01005602
                                                                        01005702
   Parse Arg SAPm                                                       01005803
                                                                        01005903
   If CicsSys >< AOSYSID Then Do                                        01006002
      Queue CicsId 'is running on system' CicsSys                       01006102
      Return 8                                                          01006202
      End                                                               01006302
                                                                        01006402
   MAXCC = 0                                                            01006506
   E = Src.Exec':  ('CicsAppl') '                                       01006613
   Command = 'D1SI VSTP'                                                01006802
   Call qMsg                                                            01006904
   Call qMsg E 'Running now tran' Command                               01007004
                                                                        01007106
   "WAIT WTO('+* SAPTHCI 509: *',",                                     01007204
            "'+DFHAC2001 *',",                                          01007304
            "'+DFHAC2002 *',",                                          01007412
            "'+DFHAC2015 *')",                                          01007512
        "AFTER('OPER ''F "CicsJob","Command"'' RESP')",                 01007612
        "JOBNAME("CicsJob")",                                           01007712
        "SECONDS(120)"                                                  01007812
                                                                        01007912
   Call CopyWaitVars 0                                                  01008012
   RC = GLBVGET('AOCASE')                                               01008304
   Select                                                               01008404
      When AOCASE=1 Then MAXCC = 0                                      01008506
      Otherwise                                                         01009104
      If AOCASE = 11 Then Call qMsg E 'Timeout occured'                 01009204
      MAXCC = 8                                                         01009804
      End                                                               01009904
                                                                        01010804
   If SAPm = 'L' Then Do                                                01010904
      "WAIT SECONDS(4)"                                                 01011018
      Command = 'D1SI STOP'                                             01011104
      Call qMsg                                                         01011204
      Call qMsg E 'Running now tran' Command                            01011304
                                                                        01011406
      "WAIT WTO('+* SAPTHCI 504: *',",                                  01011504
               "'+DFHAC2001 *',",                                       01011604
               "'+DFHAC2002 *',",                                       01011712
               "'+DFHAC2015 *')",                                       01011812
           "AFTER('OPER ''F "CicsJob","Command"'' RESP')",              01011912
           "JOBNAME("CicsJob")",                                        01012012
           "SECONDS(120)"                                               01012112
                                                                        01012212
      Call CopyWaitVars 0                                               01012312
      RC = GLBVGET('AOCASE')                                            01013004
      Select                                                            01013104
         When AOCASE=1 Then MAXCC = 0                                   01013206
         Otherwise                                                      01013904
         If AOCASE = 11 Then Call qMsg E 'Timeout occured'              01014004
         MAXCC = 8                                                      01014604
         End                                                            01014704
      End                                                               01015504
                                                                        01015606
   Call WriteMsg                                                        01015706
   If MAXCC > 0 Then Call WriteErrorMsg                                 01015806
   Return                                                               01016004
                                                                        01016104
                                                                        01017004
StartSAPBatchPOVI:                                                      01017104
                                                                        01017204
   Parse Arg Command                                                    01017704
                                                                        01017804
   MAXCC = 0                                                            01017906
   E = Src.Exec':  ('CicsAppl') '                                       01018013
                                                                        01018204
   RC = POVISEL(CicsEnv, CicsAppl)                                      01018316
   If RC = 0 Then Do                                                    01018404
      Call qMsg                                                         01018504
      Call qMsg E 'Running now tran' Command                            01018604
      Call POVIKEY 'CLEAR'                                              01018704
      Call POVITYPE 'HOME', Command                                     01018804
      Buffer = POVIKEY('ENTER')                                         01018904
                                                                        01019004
      If pos(SAP.518,translate(Buffer)) > 0 Then Do                     01019104
         Call qBuffer                                                   01019204
         MAXCC = 0                                                      01019304
         End                                                            01019404
      Else Do                                                           01019504
         Call qBuffer                                                   01019604
         Call qMsg E Command 'was not successful'                       01019704
         MAXCC = 8                                                      01019904
         End                                                            01020004
                                                                        01020104
      Call POVIKEY 'CLEAR'                                              01020204
      Call POVITYPE 'HERE','CESF LOGO'                                  01020304
      Call POVIKEY 'ENTER'                                              01020404
      "WAIT SECONDS(2)"                                                 01020504
      Call POVIEND                                                      01020604
      End                                                               01020704
                                                                        01020804
   Else Do                                                              01020904
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       01021004
      MAXCC = 8                                                         01021304
      End                                                               01021404
                                                                        01021504
   Call WriteMsg                                                        01021606
   If MAXCC > 0 Then Call WriteErrorMsg                                 01021706
   Return                                                               01021904
                                                                        01022004
                                                                        01022104
StartSAPBatchConsole:                                                   01022204
                                                                        01022304
/*                                                                      01022404
+DFHCE3549 Sign-on is complete (Language ENU).                          01022704
+07:07:00 SAPTHCI 518: Batch Input gestartet.                           01022804
+PCICS9   U084 280604 070706 D0002  12 ACCOUNT_ALPS .... CB10     1     01022904
+PCICS9   U084 280604 070710 D0002  18 FAKTUEB      .... CB10     1     01023004
+07:07:10 SAPTHCI 500: Sitzung beendet.                                 01023104
+DFHCE3590 Sign-off is complete.                                        01023204
*/                                                                      01023304
   Parse Arg Command                                                    01023404
                                                                        01023504
   MAXCC = 0                                                            01023606
   E = Src.Exec':  ('CicsAppl') '                                       01023713
                                                                        01023904
   Call qMsg                                                            01024004
   Call qMsg E 'Running now tran' Command                               01024104
                                                                        01024206
   "WAIT WTO('+* SAPTHCI 518: *',",                                     01024304
            "'+DFHAC2001 *',",                                          01024404
            "'+DFHAC2002 *',",                                          01024512
            "'+DFHAC2015 *')",                                          01024612
        "AFTER('OPER ''F "CicsJob","Command"'' RESP')",                 01024712
        "JOBNAME("CicsJob")",                                           01024812
        "SECONDS(120)"                                                  01024912
                                                                        01025012
   Call CopyWaitVars 0                                                  01025112
   RC = GLBVGET('AOCASE')                                               01025212
   Select                                                               01025312
      When AOCASE=1 Then MAXCC = 0                                      01025412
      Otherwise                                                         01025504
      If AOCASE = 11 Then Call qMsg E 'Timeout occured'                 01025604
      MAXCC = 8                                                         01026004
      End                                                               01027004
                                                                        01027106
   Call WriteMsg                                                        01027206
   If MAXCC > 0 Then Call WriteErrorMsg                                 01027306
   Return                                                               01027904
                                                                        01028004
                                                                        01028104
/*%INCLUDE AO$BTCH */                                                   01572008
/*%INCLUDE AO$ERROR */                                                  01573008
                                                                        01580001
