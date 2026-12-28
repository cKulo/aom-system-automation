/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.100  2009.10.29   14:09:29.784192 */            00031099
/*                                                                      00040001
<help>                                                                  00050010
                                                                        00060001
   Use ONCALL to handle Standby Duty Setup.                             00070002
                                                                        00080001
   Available activities                                                 00090041
                                                                        00100001
      START                                                             00110001
      ENABLE                                                            00120001
      DISABLE                                                           00130001
      SET  MVS|UNIX|AV       KUL / FLA  [NOCALL NOPAGE]                 00140079
      SHOW MVS|UNIX|AV                                                  00150079
      PAGE MVS|UNIX|AV    message text                                  00160079
      STOP                                                              00170001
                                                                        00180001
 mfg Kulovits/ITSOC                                                     00190050
                                                                        00200001
</help>                                                                 00210010
*/                                                                      00220001
                                                                        00230001
/*%INCLUDE AO$EXC */                                                    00240001
/*%INCLUDE AO$TRACE */                                                  00250001
/*%INCLUDE AO$ARG */                                                    00260001
                                                                        00270001
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00280012
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00290012
                                                                        00300001
If AOTTYPE = 'WTO' Then Do                                              00310012
   Return                                                               00320012
   End                                                                  00330012
                                                                        00340001
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00350012
   Parse Upper Var Arg arg1 arg2 .                                      00360012
   Parse Var Arg . . arg3                                               00370019
   If arg2 = '.' Then arg2 = ''                                         00380012
   activity = space(arg1 arg2)                                          00390012
                                                                        00400001
   Select                                                               00410012
/*%INCLUDE AO$HELP */                                                   00411024
                                                                        00600005
      When activity = 'START' Then Do                                   00610012
         "TRAP DEL("Src.Trapid"*)"                                      00620012
                                                                        00630001
         "TRAP ADD("Src.Trapid"CMD)",                                   00640012
          "CMD('"AOSUBSYS" ONCALL *CMD')",                              00650001
          "ACTION('EX "Src.Exec" ''&&CMD''')",                          00660001
          "AOTRAP SUPPRESS",                                            00670001
          "LOG",                                                        00680001
          "ENABLE"                                                      00690001
                                                                        00700001
         tr.0 = 0                                                       00710067
                                                                        00720067
/*       Call SetTrap 'MVS','05.11.2008','08:00','KUL'                  00963299
         Call SetTrap 'MVS','24.11.2008','08:00','FLA'                  00963388
         Call SetTrap 'MVS','08.12.2008','08:00','KUL'                  00963488
         Call SetTrap 'MVS','22.12.2008','08:00','FLA'                  00963588
         Call SetTrap 'MVS','05.01.2009','08:00','KUL'                  00963688
         Call SetTrap 'MVS','26.01.2009','08:00','FLA'                  00963792
         Call SetTrap 'MVS','09.02.2009','08:00','KUL'                  00963894
         Call SetTrap 'MVS','23.02.2009','08:00','FLA'                  00963992
         Call SetTrap 'MVS','06.03.2009','00:00','KUL'                  00964099
                                                                        00964199
         Call SetTrap 'MVS','26.03.2009','08:00','FLA'                  00964299
         Call SetTrap 'MVS','01.04.2009','00:00','NEMO'                 00964399
         Call SetTrap 'MVS','03.04.2009','16:06','KUL'                  00964499
         Call SetTrap 'MVS','04.04.2009','00:00','FLA'                  00964599
         Call SetTrap 'MVS','13.04.2009','08:00','KUL'                  00964799
         Call SetTrap 'MVS','14.04.2009','08:00','NEMO'                 00964899
         Call SetTrap 'MVS','17.04.2009','16:06','KUL'                  00964999
         Call SetTrap 'MVS','21.04.2009','08:00','NEMO'                 00965099
         Call SetTrap 'MVS','27.04.2009','16:06','FLA'                  00965299
         Call SetTrap 'MVS','28.04.2009','08:00','NEMO'                 00965399
         Call SetTrap 'MVS','30.04.2009','16:06','FLA'                  00965499
         Call SetTrap 'MVS','04.05.2009','08:00','NEMO'                 00965599
         Call SetTrap 'MVS','05.05.2009','16:06','FLA'                  00965699
         Call SetTrap 'MVS','11.05.2009','08:00','NEMO'                 00965799
         Call SetTrap 'MVS','12.05.2009','16:06','KUL'                  00965899
         Call SetTrap 'MVS','14.05.2009','08:00','NEMO'                 00965999
         Call SetTrap 'MVS','15.05.2009','16:06','KUL'                  00966099
         Call SetTrap 'MVS','18.05.2009','08:00','NEMO'                 00966199
         Call SetTrap 'MVS','19.05.2009','16:06','KUL'                  00966299
         Call SetTrap 'MVS','22.05.2009','08:00','NEMO'                 00966399
         Call SetTrap 'MVS','26.05.2009','16:06','FLA'                  00966499
         Call SetTrap 'MVS','28.05.2009','08:00','NEMO'                 00966599
         Call SetTrap 'MVS','29.05.2009','16:06','FLA'                  00966699
         Call SetTrap 'MVS','02.06.2009','08:00','NEMO'                 00966799
         Call SetTrap 'MVS','04.06.2009','16:06','FLA'                  00966899
         Call SetTrap 'MVS','08.06.2009','08:00','KUL'                  00967099
         Call SetTrap 'MVS','15.06.2009','08:00','NEMO'                 00967199
         Call SetTrap 'MVS','18.06.2009','16:06','KUL'                  00967299
         Call SetTrap 'MVS','22.06.2009','08:00','NEMO'                 00967499
         Call SetTrap 'MVS','25.06.2009','16:06','FLA'                  00967599
         Call SetTrap 'MVS','29.06.2009','08:00','NEMO'                 00967699
         Call SetTrap 'MVS','03.07.2009','16:06','FLA'                  00967799
         Call SetTrap 'MVS','06.07.2009','08:00','KUL'                  00967999
         Call SetTrap 'MVS','10.07.2009','08:00','NEMO'                 00968099
         Call SetTrap 'MVS','13.07.2009','16:06','KUL'                  00968199
         Call SetTrap 'MVS','14.07.2009','08:00','NEMO'                 00968299
         Call SetTrap 'MVS','17.07.2009','16:06','KUL'                  00968399
         Call SetTrap 'MVS','20.07.2009','00:00','FLA'                  00968599
         Call SetTrap 'MVS','21.07.2009','08:00','NEMO'                 00968699
         Call SetTrap 'MVS','27.07.2009','16:06','FLA'                  00968799
         Call SetTrap 'MVS','28.07.2009','08:00','NEMO'                 00968899
         Call SetTrap 'MVS','31.07.2009','16:06','FLA'                  00968999
         Call SetTrap 'MVS','03.08.2009','08:00','NEMO'                 00969099
         Call SetTrap 'MVS','05.08.2009','16:06','FLA'                  00969199
         Call SetTrap 'MVS','10.08.2009','00:00','KUL'                  00969299
         Call SetTrap 'MVS','11.08.2009','08:00','NEMO'                 00969399
         Call SetTrap 'MVS','12.08.2009','16:06','KUL'                  00969499
         Call SetTrap 'MVS','17.08.2009','08:00','NEMO'                 00969599
         Call SetTrap 'MVS','19.08.2009','16:06','KUL'                  00969699
                                                                        00969799
         Call SetTrap 'MVS','21.08.2009','08:00','NEMO'                 00969899
         Call SetTrap 'MVS','26.08.2009','16:06','KUL'                  00969999
         Call SetTrap 'MVS','31.08.2009','00:00','FLA'                  00970099
         Call SetTrap 'MVS','31.08.2009','08:00','NEMO'                 00970199
         Call SetTrap 'MVS','01.09.2009','16:06','FLA'                  00970299
         Call SetTrap 'MVS','03.09.2009','08:00','NEMO'                 00970399
         Call SetTrap 'MVS','07.09.2009','16:06','FLA'                  00970499
         Call SetTrap 'MVS','08.09.2009','08:00','NEMO'                 00970599
         Call SetTrap 'MVS','10.09.2009','16:06','FLA'                  00970699
         Call SetTrap 'MVS','14.09.2009','08:00','NEMO'                 00970799
         Call SetTrap 'MVS','17.09.2009','16:06','KUL'                  00970899
         Call SetTrap 'MVS','21.09.2009','08:00','NEMO'                 00970999
         Call SetTrap 'MVS','24.09.2009','16:06','KUL'                  00971099
         Call SetTrap 'MVS','28.09.2009','08:00','NEMO'                 00971199
         Call SetTrap 'MVS','01.10.2009','16:06','FLA'                  00971299
         Call SetTrap 'MVS','07.10.2009','08:00','NEMO'                 00971399
         Call SetTrap 'MVS','12.10.2009','08:00','KUL'                  00971499
         Call SetTrap 'MVS','14.10.2009','08:00','NEMO'                 00971599
         Call SetTrap 'MVS','16.10.2009','16:06','KUL'  */              00971699
                                                                        00971799
/*       Call SetTrap 'MVS','21.10.2009','08:00','NEMO'                 00971899
         Call SetTrap 'MVS','27.10.2009','16:06','KUL'                  00971999
         Call SetTrap 'MVS','28.10.2009','08:00','NEMO'                 00972099
         Call SetTrap 'MVS','30.11.2009','16:06','KUL'                  00972199
         Call SetTrap 'MVS','04.11.2009','08:00','NEMO'                 00972399
         Call SetTrap 'MVS','06.11.2009','16:06','KUL'                  00972499
         Call SetTrap 'MVS','09.11.2009','08:00','NEMO'                 00972599
         Call SetTrap 'MVS','12.11.2009','16:06','KUL'                  00972699
         Call SetTrap 'MVS','16.11.2009','08:00','NEMO'                 00972799
         Call SetTrap 'MVS','19.11.2009','16:06','FLA'                  00972899
         Call SetTrap 'MVS','23.11.2009','08:00','NEMO'                 00972999
         Call SetTrap 'MVS','26.11.2009','16:06','FLA'                  00973099
         Call SetTrap 'MVS','30.11.2009','08:00','NEMO'                 00973199
         Call SetTrap 'MVS','01.12.2009','16:06','KUL'                  00973299
         Call SetTrap 'MVS','07.12.2009','08:00','NEMO'                 00973399
         Call SetTrap 'MVS','10.12.2009','16:06','FLA'                  00973499
         Call SetTrap 'MVS','14.12.2009','08:00','NEMO'                 00973599
         Call SetTrap 'MVS','17.12.2009','16:06','FLA'                  00973699
         Call SetTrap 'MVS','21.12.2009','08:00','NEMO'                 00973799
         Call SetTrap 'MVS','24.12.2009','16:06','FLA'                  00973899
         Call SetTrap 'MVS','28.12.2009','08:00','NEMO' */              00973999
                                                                        00974099
         Call SetTrap 'MVS','29.10.2009','08:00','KUL'                  00974199
         Call SetTrap 'MVS','02.11.2009','08:00','FLA'                  00974299
         Call SetTrap 'MVS','09.11.2009','08:00','KUL'                  00974399
         Call SetTrap 'MVS','16.11.2009','08:00','FLA'                  00974499
         Call SetTrap 'MVS','23.11.2009','08:00','KUL'                  00974599
         Call SetTrap 'MVS','30.11.2009','08:00','FLA'                  00974699
         Call SetTrap 'MVS','07.12.2009','08:00','KUL'                  00974799
         Call SetTrap 'MVS','14.12.2009','08:00','FLA'                  00974899
         Call SetTrap 'MVS','21.12.2009','08:00','KUL'                  00974999
         Call SetTrap 'MVS','28.12.2009','08:00','FLA'                  00975099
                                                                        00975199
/*       Call SetTrap 'AV',02.06.2008,,'SED'                            00975299
         Call SetTrap 'AV',23.06.2008,,'KAH'*/                          00975399
                                                                        00975499
         Call SetTrap /* issue only notexpired traps */                 00975599
         End                                                            00975699
                                                                        00975799
      When activity = 'ENABLE' Then Do                                  00976099
         "TRAP ENABLE("Src.Trapid"0*)"                                  00980021
         End                                                            00990012
                                                                        01000001
      When activity = 'DISABLE' Then Do                                 01010012
         "TRAP DISABLE("Src.Trapid"0*)"                                 01020021
         End                                                            01030012
                                                                        01040001
      When activity = 'SET AV',                                         01050079
         ! activity = 'SET MVS',                                        01050179
         ! activity = 'SET UNIX' Then Do                                01050279
         Parse Var Arg . . arg3 arg4                                    01051019
/*       Select                                                         01052089
            When arg2 = 'MVS'     Then Extension = 115501               01053179
            When arg2 = 'UNIX'    Then Extension = 115502               01053279
            When arg2 = 'DB'      Then Extension = 115503               01053379
            When arg2 = 'INTEL'   Then Extension = 115504               01053479
            When arg2 = 'TELEKOM' Then Extension = 115505               01053579
            When arg2 = 'SAP'     Then Extension = 115506               01053679
            When arg2 = 'AV'      Then Extension = 115507               01053779
            Otherwise                                                   01053879
            End                                                         01054079
         Call SetOnCall Extension, 'ONCALL-'arg2, arg3, arg4 */         01060089
         Call SetOnCall 'ONCALL-'arg2, arg3, arg4                       01061091
         Call ShowOnCall 'ONCALL-'arg2                                  01070079
         End                                                            01080012
                                                                        01090001
      When activity = 'SHOW AV',                                        01091079
         ! activity = 'SHOW MVS',                                       01092079
         ! activity = 'SHOW UNIX' Then Do                               01093079
         Call ShowOnCall 'ONCALL-'arg2                                  01110079
         End                                                            01120012
                                                                        01130001
      When activity = 'PAGE AV',                                        01131079
         ! activity = 'PAGE MVS',                                       01132079
         ! activity = 'PAGE UNIX' Then Do                               01133079
         Parse Var Arg . . arg3                                         01141019
         If arg3 = '' Then arg3 = 'Please Call OS IT Service Center',   01150012
                                  '+43 5 1766 11525'                    01160072
         RC = aom$sms('ONCALL-'arg2 arg3)                               01170079
         If RC = 'N' Then Do                                            01171017
            Queue "Page request (maybe) failed !!!!"                    01173016
            Queue "Repeat Page request, or use other method"            01174016
                                                                        01174116
            Call aom$smtp '',,                                          01175016
                          'SMS(ONCALL-'arg2')',,                        01176179
                          '',,                                          01176285
                          '',,                                          01176385
                          arg3,,                                        01178034
                          ''                                            01179034
                                                                        01179134
            Call aom$smtp '',,                                          01179234
                          'eMail(KUL)',,                                01179334
                          'eMail(ONCALL-'arg2')',,                      01179479
                          '',,                                          01179585
                          "Page request (maybe) failed !!!!",,          01179634
                          'ONCALL-'arg2 'SMS' arg3                      01179779
            End                                                         01180016
         End                                                            01181016
                                                                        01190001
      When activity = 'STOP' Then Do                                    01202052
         "TRAP DEL("Src.Trapid"*)"                                      01210012
         End                                                            01220012
                                                                        01230001
      Otherwise                                                         01240012
         Queue "Exec" Src.Exec "does not support activity" activity     01250012
      End                                                               01260012
   End                                                                  01270012
                                                                        01280005
/*%INCLUDE AO$INFO */                                                   01291022
Return                                                                  01300012
                                                                        01310001
                                                                        01320001
SetOnCall: Procedure expose Src. AOM.                                   01330035
                                                                        01340013
   Parse Arg ReqGroup, ReqUser, ReqOption                               01350091
                                                                        01360001
   RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                     01370012
   PoolName = AOM.PhoneBook.PoolName                                    01380004
                                                                        01390004
   RC = SHARVGET(PoolName, "AOM.User.")                                 01401035
   RC = SHARVGET(PoolName, "AOM.Group.")                                01410012
                                                                        01420004
   iGrp = SearchList(PoolName, "AOM.Group.", "Name", ReqGroup)          01430004
   If iGrp > 0 Then Do                                                  01440012
      iUsr = SearchList(PoolName, "AOM.User.", "NickName", ReqUser)     01450004
      If iUsr > 0 Then Do                                               01460012
         If AOM.User.iUsr.Office.Mobile = "" Then Do                    01463354
            Queue "No Mobile phone number available for",               01469154
                   AOM.User.iUsr.DisplayAs                              01469354
            Return 8                                                    01469435
            End                                                         01469535
                                                                        01550001
         Do m = 1 to AOM.Group.iGrp.Member.0                            01551054
            mUsr = value('AOM.User.'AOM.Group.iGrp.Member.m.Token)      01552054
            If iUsr = mUsr Then Do                                      01552354
               If AOM.Group.iGrp.CheckAssign = '1' Then Do              01552554
                  AOM.Group.iGrp.OnDuty = iUsr                          01552654
                  Do i = 1 To AOM.Group.iGrp.Member.0                   01552854
                     AOM.Group.iGrp.Member.i.Status = ''                01553054
                     End                                                01553154
                  AOM.Group.iGrp.Member.m.Status = 'OnDuty'             01553254
                  End                                                   01553354
               Else Do                                                  01553454
                  If wordpos(iUsr,AOM.Group.iGrp.OnDuty) = 0 Then Do    01553554
                     AOM.Group.iGrp.OnDuty = space(,                    01553654
                                       AOM.Group.iGrp.OnDuty iUsr)      01553754
                     AOM.Group.iGrp.Member.m.Status = 'OnDuty'          01553854
                     End                                                01553954
                  End                                                   01554054
/*             AOM.Group.iGrp.User.0 = 1                                01554154
               AOM.Group.iGrp.User.1 = iUsr*/                           01554254
               RC = SHARVPUT(PoolName,"AOM.Group."iGrp".")              01554355
                                                                        01554454
/*             RemoteExec = 'CCqPUT ACQ'                                01554591
               ReqTimeOut = 60                                          01554691
               ReqNumber = space(AOM.User.iUsr.Office.Mobile,0)         01554754
                                                                        01554854
               Data = "Call REXX "RemoteExec ReqTimeOut,                01554991
                                          "/"ReqGroup !!,               01555091
                                          "/"ReqNumber !!,              01555291
                                          "/"ReqOption"/" */            01555391
               RemoteExec = 'SETONCALL'                                 01555491
               ReqNumber = space(AOM.User.iUsr.Office.Mobile,0)         01555691
                                                                        01555791
               Data = "Call REXX "RemoteExec ReqGroup,                  01555891
                                             ReqNumber,                 01556091
                                             ReqOption                  01556191
               RC = LNKCHECK('COM1')                                    01556291
               IF RC = -4 Then Do                                       01556391
                  "LINK START LINKID('COM1')"                           01556491
                  RC = LNKCHECK('COM1')                                 01556591
                  End                                                   01556691
               If RC = 0 Then Do                                        01556791
                  RC = COMSDRCV('COM1', Data, 'USRDATA',4096)           01556891
                  If RC = 0 Then Do                                     01556991
                     COMDATA.1 = COMDATA.1                              01557091
                     Parse Var COMDATA.1 dlm 2 lines.0 (dlm) lines      01557191
                     Do lines.0                                         01557291
                        Parse Var lines line (dlm) lines                01557391
                        Queue line                                      01557491
                        End                                             01557591
                     End                                                01557691
                  Else Do                                               01557791
                     Queue "++" Src.Exec "LINK COM1 SEND/RCV failed!!!!"01557891
                     Return 12                                          01557991
                     End                                                01558091
                  End                                                   01558191
               Else Do                                                  01558291
                  Queue "++" Src.Exec "LINK COM1 is inactive !!!!!"     01558391
                  Return 12                                             01558491
                  End                                                   01558591
               Leave                                                    01558691
               End                                                      01558791
            End                                                         01558891
                                                                        01559054
         If iUsr >< mUsr Then Do                                        01830054
            Queue "User" ReqUser "is not valid for group" ReqGroup      01840013
            Return 8                                                    01850013
            End                                                         01860013
         End                                                            01870013
      Else Do                                                           01880013
         Queue "User" ReqUser "not found"                               01890013
         Return 8                                                       01900013
         End                                                            01910013
      End                                                               01920013
   Else Do                                                              01930013
      Queue "Group" ReqGroup "not found"                                01940013
      Return 8                                                          01950013
      End                                                               01960013
                                                                        01970013
   Return 0                                                             01980013
                                                                        01990013
                                                                        02000013
ShowOnCall: Procedure                                                   02010013
                                                                        02020013
   Parse Arg ReqGroup                                                   02030013
                                                                        02040013
   RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                     02050013
   PoolName = AOM.PhoneBook.PoolName                                    02060013
                                                                        02070013
   RC = SHARVGET(PoolName,"AOM.User.")                                  02081035
   RC = SHARVGET(PoolName,"AOM.Group.")                                 02090013
                                                                        02100013
   iGrp = SearchList(PoolName, "AOM.Group.", "Name", ReqGroup)          02110013
   If iGrp > 0 Then Do                                                  02120013
      Do i = 1 To words(AOM.Group.iGrp.OnDuty)                          02121054
         iUsr = word(AOM.Group.iGrp.OnDuty,i)                           02130054
         Queue 'Standby Duty for' ReqGroup', Group-ID('iGrp')'          02140054
         Queue '  User' iUsr                                            02150054
         If iUsr > 0 Then Do                                            02160054
            Queue '  Name:         ' AOM.User.iUsr.DisplayAs            02170054
            Queue '  Nick Name:    ' AOM.User.iUsr.NickName             02190054
            Queue '  Tel (Office): ' AOM.User.iUsr.Office.Phone         02200054
            Queue '  Tel (Mobile): ' AOM.User.iUsr.Office.Mobile        02210054
            Queue '  eMail:        ' AOM.User.iUsr.eMailAddr            02230154
            End                                                         02231054
         End                                                            02232054
      End                                                               02240013
   Else Do                                                              02250013
      Queue "Group" ReqGroup "not found"                                02260013
      End                                                               02270013
                                                                        02280013
   Return                                                               02290013
                                                                        02290135
                                                                        02290235
SearchList: Procedure                                                   02320013
                                                                        02330013
   Parse Arg PoolName, List, Key, String                                02340013
                                                                        02350013
   RC = SHARVGET(PoolName,List)                                         02360013
   Do i = 1 to value(List"0")                                           02370013
      If value(List""i"."Key) = String Then Do                          02380013
         Return i                                                       02390013
         End                                                            02400013
      End                                                               02410013
   Return 0                                                             02420013
                                                                        02430000
                                                                        02440001
SetTrap:                                                                02441025
                                                                        02442025
   Parse Upper Arg argGroup, ddmmyyyy, hhmm, argBoy                     02443073
                                                                        02444025
   If tr.0 = -1 Then Return                                             02444195
                                                                        02444267
   If arg() > 0 Then Do                                                 02444367
      If arg(3,'Omitted') = 1 Then hhmm = "08:00"                       02444475
      mmddyyyy = translate('12.34.5678',ddmmyyyy,'34.12.5678')          02445067
      mmddyyyy = translate(mmddyyyy, '/', '.')                          02446067
      TOD = translate('1234.56.78',ddmmyyyy,'78.56.1234') hhmm":01"     02446195
                                                                        02447067
      If tr.0 > 0 Then Do                                               02447595
         t = tr.0                                                       02447667
/*       if tr.t.sTOD >= TOD Then Do                                    02447981
            Say '++' Src.Exec": SetTraps not in sort order, id="t       02448067
            tr.0 = -1                                                   02448167
            Return                                                      02448267
            End */                                                      02448381
         tr.t.eTOD = TOD                                                02448470
         End                                                            02448567
                                                                        02448681
      t = tr.0 + 1                                                      02448767
      tr.t.GROUP = argGroup                                             02448873
      tr.t.sTOD = TOD                                                   02448973
      tr.t.eTOD = "9999.12.31 24:00:00"                                 02449073
      tr.t.TIME = hhmm":01"                                             02449195
      tr.t.DATE = mmddyyyy                                              02449273
      tr.t.BOY = argBoy                                                 02449373
      tr.0 = t                                                          02449473
                                                                        02449573
      End                                                               02449673
   Else Do                                                              02449773
      id = 0                                                            02449873
      cTOD = translate('1234.56.78',date('S'),'12345678') time('N')     02449973
      Do t = 1 to tr.0                                                  02450067
         Select                                                         02450167
            When cTOD > tr.t.eTOD Then Nop                              02450267
            When zbetween(cTOD, tr.t.sTOD, tr.t.eTOD) Then              02450367
               "TRAP ADD("TrapId()") TOD(*)",                           02450467
                 "ACTION('EX "Src.Exec" ''SET" tr.t.GROUP tr.t.BOY,     02450573
                 "NOCALL NOPAGE'' ')",                                  02450667
                 "DISABLE"                                              02450767
            Otherwise                                                   02450867
               "TRAP ADD("TrapId()") TOD("tr.t.TIME tr.t.DATE")",       02450967
                 "ACTION('EX "Src.Exec" ''SET" tr.t.GROUP tr.t.BOY,     02451179
                 "'' ')",                                               02451279
                 "DISABLE"                                              02451367
            End                                                         02451467
         End                                                            02451567
      End                                                               02451667
                                                                        02451767
   Return                                                               02451867
                                                                        02451967
                                                                        02452001
/* Returns an unique TRAP Identifier */                                 02460001
                                                                        02470001
TrapId:                                                                 02480001
   Return Src.Trapid''right(value('id',id+1),8,'0')                     02490012
                                                                        02500001
                                                                        02510001
/*%INCLUDE AO$ERROR */                                                  02520001
                                                                        02530001
