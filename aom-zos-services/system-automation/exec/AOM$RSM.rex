/* Rexx */                                                              00000110
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00000210
/*%Copyright All Rights Reserved.  */                                   00000310
/*%Copyright Version 01.47  2009.01.23   18:33:41.057984 */             00000446
/*                                                                      00000510
<help>                                                                  00000646
                                                                        00000717
   Starts Resource State Manager component of AF/Operator.              00000817
   Automates some error situations:                                     00000918
      KAO02013  Request STOP ignored. Resource ... is                   00001018
                unrecoverable and must be reset.                        00001118
      KAO02016 A recovery event failed for resource UC4. (KAORREVF)     00001244
      KAO02018 Recovery for UC4 terminated because resource is still    00001344
               ACTIVE. (KAORRRSF)                                       00001444
                                                                        00001544
   Available activities                                                 00001617
                                                                        00001717
      START                                                             00001817
      INIT                                                              00001917
      STOP                                                              00002017
                                                                        00002110
</help>                                                                 00002217
*/                                                                      00002310
/*%INCLUDE AO$EXC */                                                    00002410
/*%INCLUDE AO$TRACE */                                                  00002510
/*%INCLUDE AO$ARG */                                                    00002610
                                                                        00002710
Parse Upper Var Arg arg1 arg2 arg3 .                                    00002814
                                                                        00002910
If arg2 = '.' Then arg2 = ''                                            00003014
activity = space(arg1 arg2)                                             00003114
                                                                        00003210
If arg3 = '' Then arg3 = 'SYS'mvsvar('SYMDEF','S')                      00003314
                                                                        00003410
Call SHARVGET "SYSTEM","SYS."                                           00003542
Call SYSVGET 'AOSYSID'                                                  00004014
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00004314
                                                                        00004414
If AOTTYPE = 'WTO' Then Do                                              00004514
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00004614
                         Else Parse Var AOTEXT msgid .                  00004714
   Select                                                               00004814
      When msgid = 'KAO02010' Then Call ZSMTP                           00004940
      When msgid = 'KAO02012' Then Call ZSMTP                           00005040
      When msgid = 'KAO02013' Then Call ResetResource                   00005240
      When msgid = 'KAO02016' Then Call ZSMTP                           00005344
      When msgid = 'KAO02018' Then Call ReMonitor                       00005444
      When msgid = 'KAO04006' Then Call TimedOut                        00005544
      Otherwise                                                         00005644
      End                                                               00005744
   End                                                                  00005844
                                                                        00005944
If AOTTYPE = 'CMD',                                                     00006044
 ! AOTTYPE = 'TOD' Then Do                                              00006144
                                                                        00006244
   /*RC = SHARVGET("SYSTEM","AOM.RCF")*/                                00006344
   AOM.RCF.Mode        = ""           /* "", "PLEX=" */                 00006444
   AOM.RCF.Profile     = "OSPLEX"     /* "BPLEX" */                     00006544
   AOM.RCF.RestartType = "WARM"             /* WARM, COLD */            00006644
   If SYS.OSLVL = '1.9.0' Then AOM.RCF.Profile = "ZOS19"                00006744
   If SYS.OSLVL = '1.A.0' Then AOM.RCF.Profile = "ZOS1A"                00006845
                                                                        00006945
   Select                                                               00007045
      When AOSYSID = "SY1" Then Do                                      00007145
     /*  AOM.RCF.Profile = "CPCA" */       /* Cold Standby */           00007245
         End                                                            00007345
      When AOSYSID = "SY3" Then Do                                      00007445
/*       AOM.RCF.Mode = "PLEX=OSPLEX"                                   00007545
         AOM.RCF.Profile     = ""    */                                 00007645
         End                                                            00007745
      When AOSYSID = "SY4" Then Do                                      00007845
         End                                                            00008039
      Otherwise                                                         00008139
      AOM.RCF.Mode = ""                                                 00008239
      End                                                               00008339
                                                                        00008439
   Select                                                               00008539
/*%INCLUDE AO$HELP */                                                   00008639
      When activity = 'START' Then Do                                   00008739
         "TRAP DEL("Src.TrapId"*)"                                      00008839
         TIOT = RxTIOT("RKANISP")                                       00008939
         If length(TIOT) > 0 Then Do                                    00009039
            Parse Var TIOT NL 2 TIOT                                    00009139
            Parse Var TIOT dlm 2 TIOT.DdName,                           00009239
                          (dlm)  TIOT.DsName,                           00009339
                          (dlm)  TIOT.VolSer (NL) TIOT                  00009439
            If TIOT.DdName = "RKANISP" Then Do                          00009539
               Call KAORSTRT strip(TIOT.DsName),,                       00009639
                             "RCF",,                                    00009739
                             AOM.RCF.Mode !! AOM.RCF.Profile,,          00009839
                             AOM.RCF.RestartType                        00009939
               End                                                      00010039
            Else Do                                                     00010139
               End                                                      00010239
            End                                                         00010339
   /*    Call KAORSTRT '', RCF.CmdPrefix, RCF.Profile, RCF.RestartMode*/00010439
   /*    "OPER 'RCF INITIATE" RCF.Mode !! RCF.Profile*/                 00010539
                                                                        00010639
   /*                                                                   00010739
   KAO02013 Request STOP ignored. Resource ... is unrecoverable and must00010839
            be reset.                                                   00010939
   */                                                                   00011039
         "TRAP ADD("Src.TrapId"KAO02013)",                              00011239
              "WTO('KAO02013 *')",                                      00011339
              "ACTION('EX "Src.Exec"')",                                00011439
              "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID) LOG ENABLE"       00011539
                                                                        00011639
   /*                                                                   00011739
   KAO04006 The START for Resource .... has either timed out or ended   00011839
            unsuccessfully. (KAORREQ5)                                  00011939
   */                                                                   00012039
         "TRAP ADD("Src.TrapId"KAO04006)",                              00012239
              "WTO('KAO04006 *')",                                      00012339
              "ACTION('EX "Src.Exec"')",                                00012439
              "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID) LOG ENABLE"       00012539
                                                                        00012639
   /*                                                                   00012740
   KAO02012 RECOVERY is being attempted for resource ....               00012840
   KAO02010 The retry limit for resource .... has been reached.         00012940
   KAO02016 A recovery event failed for resource .... .                 00013140
   */                                                                   00013440
         "TRAP ADD("Src.TrapId"KAO02010)",                              00013640
              "WTO('KAO02010 *')",                                      00013740
              "ACTION('EX "Src.Exec"')",                                00013840
              "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID) LOG ENABLE"       00013940
         "TRAP ADD("Src.TrapId"KAO02012)",                              00014040
              "WTO('KAO02012 *')",                                      00014140
              "ACTION('EX "Src.Exec"')",                                00014240
              "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID) LOG ENABLE"       00014340
         "TRAP ADD("Src.TrapId"KAO02016)",                              00014440
              "WTO('KAO02016 *')",                                      00014540
              "ACTION('EX "Src.Exec"')",                                00014640
              "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID) LOG ENABLE"       00014740
                                                                        00014840
         End                                                            00014940
                                                                        00015040
      When activity = 'INIT' Then Do                                    00015140
         "OPER 'RCF INIT "arg3"'"                                       00015240
         End                                                            00015340
                                                                        00015440
      When activity = 'STOP' Then Do                                    00015540
         "OPER 'RCF TERMINATE  "arg3"'"                                 00015640
         End                                                            00015740
                                                                        00015840
      Otherwise                                                         00015940
   /*%INCLUDE AO$EVENT */                                               00016040
      End                                                               00016140
   End                                                                  00016240
                                                                        00016340
/*%INCLUDE AO$INFO */                                                   00016440
Return                                                                  00016540
                                                                        00016640
                                                                        00016740
TimedOut: Procedure                                                     00016840
                                                                        00016940
   Call GLBVGET 'AOTEXT', 'AOSID'                                       00017040
   If AOSID = 'SY3' Then Return                                         00017140
                                                                        00017240
   Parse Var AOTEXT MsgId MsgText '(' .                                 00017340
   Msg = '('strip(AOSID)')' MsgText                                     00017440
   RC = aom$sms('ONCALL-MVS' Msg)                                       00017540
                                                                        00017641
   Call ZSMTP                                                           00017741
   Return                                                               00017840
                                                                        00017940
                                                                        00018040
ResetResource: Procedure expose AOTEXT Src.                             00018143
                                                                        00018240
/*                                                                      00018340
   KAO02013 Request STOP ignored. Resource NMP is unrecoverable and must00018440
            be reset.                                                   00018540
*/                                                                      00018640
                                                                        00018740
   Parse Var AOTEXT . "Request " Activity,                              00018840
                      " ignored. Resource " Resource .                  00018940
                                                                        00019040
   Parse Var Activity Activity Qualifier                                00019140
/*                                                                      00019240
   RCF RESET TEST                                                       00019340
   KAO01104 SCHEDULE performed for 1 Resource(s). (KAORRCFF)            00019440
*/                                                                      00019540
   "WAIT WTO('KAO01104 *')",                                            00019640
        "AFTER('OPER ''RCF RESET "Resource" YES''')",                   00019740
        "SYSID(&AOSYSID)",                                              00019840
        "SECONDS(30)"                                                   00019940
                                                                        00020040
   RC = GLBVGET('AOCASE')                                               00020140
                                                                        00020240
   Select                                                               00020340
      When AOCASE = 1 Then Do                                           00020440
        "OPER 'RCF "Activity Resource Qualifier"'"                      00020540
         End                                                            00020640
      When AOCASE = 11 Then Do   /* time out */                         00020740
         Queue "++" Src.Exec ": WAIT WTO has timed out"                 00020840
         End                                                            00020940
      Otherwise                                                         00021040
      End                                                               00021140
                                                                        00021241
   Call ZSMTP                                                           00021341
                                                                        00021440
   Return                                                               00021540
                                                                        00021640
                                                                        00021740
/*%INCLUDE AO$ERROR */                                                  00021840
                                                                        00021940
                                                                        00022040
                                                                        00022140
/* this is dead code !!!! */                                            00022240
                                                                        00022340
                                                                        00022440
                                                                        00022540
Parse Upper Var Arg arg1 arg2 .                                         00022640
                                                                        00022740
If arg2 = '.' Then arg2 = ''                                            00022840
activity = space(arg1 arg2)                                             00022940
                                                                        00023040
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00023140
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00023240
                                                                        00023340
If aottype = 'CMD',                                                     00023440
 ! aottype = 'TOD' Then Do                                              00023540
   Select                                                               00023640
      When activity = 'START' Then Do                                   00023740
         "TRAP DEL("Src.TrapId"*)"                                      00023840
                                                                        00023940
         "TRAP ADD("Src.TrapId"RCFSTART)",                              00024040
          "CMD('RCF START *')",                                         00024140
          "ACTION('EX "Src.Exec" ''CHECK''')",                          00024240
          "SYSID(*)",                                                   00024340
          "AOTRAP",                                                     00024440
          "LOG",                                                        00024540
          "ENABLE"                                                      00024640
                                                                        00024740
         "TRAP ADD("Src.TrapId"RCFSTOP)",                               00024840
          "CMD('RCF STOP *')",                                          00024940
          "ACTION('EX "Src.Exec" ''CHECK''')",                          00025040
          "SYSID(*)",                                                   00025140
          "AOTRAP",                                                     00025240
          "LOG",                                                        00025340
          "ENABLE"                                                      00025440
         End                                                            00025540
                                                                        00025640
      When activity = 'CHECK' Then Do                                   00025740
         Parse Upper Var AOTEXT . Req Resource .                        00025840
         /* RCF STOP *                                                  00025940
            RCF STOP EJES*                                              00026040
            RCF STOP GROUP=SYSEJES */                                   00026140
         If Resource = '*' Then Return                                  00026240
                                                                        00026340
         RC = SHARVGET("SYSTEM","AOM.RCF.");                            00026440
         Prof = AOM.RCF.Profile.Name                                    00026540
         RC = SHARVGET("SYSTEM","šAFX_RS."Prof"."Resource".šACTUAL")    00026640
         If value("šAFX_RS."Prof"."Resource".šACTUAL") = Req Then Do    00026740
            RC = SHARVGET("SYSTEM","AOM.WTO.")                          00026840
            msgid = AOM.Wto.MsgPrefix'2017'                             00026940
            msgtext = 'Resource' Resource 'already in' Req 'state.',    00027040
                      'Event will be cancelled'                         00027140
            "WTO ' "msgtext"'",                                         00027240
              "MSGID("msgid")",                                         00027340
              "ROUT("AOM.Wto.Rout")",                                   00027440
              "DESC("AOM.Wto.Desc")"                                    00027540
            End                                                         00027640
         End                                                            00027740
                                                                        00027840
      When activity = 'STOP' Then Do                                    00027940
         "TRAP DEL("Src.TrapId"*)"                                      00028040
         End                                                            00028140
      Otherwise                                                         00028240
      End                                                               00028340
   End                                                                  00028440
                                                                        00028540
Return                                                                  00028640
                                                                        00029040
