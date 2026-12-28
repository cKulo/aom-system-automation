/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2000.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.59  2009.03.25   15:26:00.627760 */             00031058
                                                                        00040041
H.PAGE = 0                                                              00050019
H.LINE = 1                                                              00060000
H.LINES = 108                                                           00070057
H.NEWREPORT = 0                                                         00080000
TOC.0 = 0                                                               00081009
TOC.$L = 0                                                              00082020
MBR. = 0                                                                00083049
                                                                        00090000
parse upper arg Profile . '(' option                                    00100058
                                                                        00110000
SOURCE = "N"                                                            00111058
                                                                        00112058
Do i = 1 to words(option)                                               00113058
   word = word(option,i)                                                00114058
   Select                                                               00115058
      When abbrev('SOURCE', word, 1 ) Then SOURCE = 'Y'                 00116058
      When abbrev('NOSOURCE', word, 3 ) Then SOURCE = 'N'               00117058
      Otherwise                                                         00119958
      Say 'Invalid Option, found' word                                  00120058
      Return 8                                                          00120158
      End                                                               00120258
   End                                                                  00120358
                                                                        00120458
If sysvar('SYSISPF') = 'NOT ACTIVE' then do                             00121000
   "PDF CMD(%"sysvar('SYSICMD') Profile")"                              00130000
   Exit 0                                                               00140000
   End                                                                  00150000
                                                                        00160057
Globals = 'Profile SOURCE'                                              00170058
                                                                        00340000
"ISPEXEC LMINIT DATAID(XID) DDNAME(AOMEXECS) ENQ(SHR)"                  00350043
"ISPEXEC LMOPEN DATAID(&XID) OPTION(INPUT)"                             00360000
                                                                        00370000
Call LoadIspfTables Profile                                             00380006
                                                                        00390000
Call ListTitle                                                          00400056
                                                                        00400156
Call ListSystems                                                        00400256
                                                                        00401032
Call ListResourcePredecessor                                            00402032
Call ListResourcePredSucc                                               00410000
Call ListResourceDefinition                                             00420006
                                                                        00430000
If SOURCE = "Y" Then Do                                                 00431058
   Call ListExec '$$*',,                                                00440058
   'Automated Operations, Startup parameter member'                     00441058
   Call ListExec 'AOM$*',,                                              00450058
   'Automated Operations, Init and Housekeeping'                        00451058
   Call ListExec 'AUTO*',,                                              00460058
   'Automated Operations, Automation Execs'                             00461058
   Call ListExec 'AO$*',,                                               00470058
   'Automated Operations, REXX include members'                         00471058
   Call ListExec 'MCF$*',,                                              00480058
   'Automated Operations, Message Control Facility'                     00481058
   Call ListExec 'RX*',,                                                00490058
   'Automated Operations, REXX external functions'                      00490158
   Call ListExec 'POVI*',,                                              00491058
   'Automated Operations, POVI external functions'                      00492058
   Call ListExec 'XOC$*',,                                              00500058
   'Automated Operations, Exceptions from OMEGAMON/CICS'                00501058
   Call ListExec 'XOM$*',,                                              00520058
   'Automated Operations, Exceptions from OMEGAMON/MVS'                 00521058
   Call ListExec '*',,                                                  00531058
   'Automated Operations, Miscellaneous Execs'                          00531158
   End                                                                  00532058
                                                                        00540014
Call PrintTableOfContents                                               00550009
Call PrintTrailer                                                       00551009
                                                                        00560000
"EXECIO 0 DISKW SYSPRINT (FINIS"                                        00670031
                                                                        00690000
"ISPEXEC LMCLOSE DATAID(&XID)"                                          00700000
"ISPEXEC LMFREE DATAID(&XID)"                                           00710000
                                                                        00720000
return                                                                  00730000
                                                                        00740000
                                                                        00750000
ListTitle: Procedure expose (Globals) SY. LID H. TOC.                   00760057
                                                                        00770000
   Title = 'System Automation, Managed Resources for Profile' Profile   00771056
   H.NEWREPORT = 1                                                      00780000
   H.0 = 1                                                              00790056
   H.1 = '1'                                                            00800000
   H.1 = overlay(Title, H.1, 2)                                         00810056
                                                                        00960000
   Call TOC 1, Title                                                    00961056
   Call PUT('')                                                         00962057
                                                                        01190000
   Return                                                               01210056
                                                                        01220000
                                                                        01230000
ListSystems: Procedure expose (Globals) SY. LID H. TOC.                 01230157
                                                                        01230256
   H.NEWREPORT = 1                                                      01230356
   H.0 = 4                                                              01230456
   H.1 = '1'                                                            01230556
   H.1 = overlay('Managed Systems', H.1, 2)                             01230656
   H.2 = '-'                                                            01230756
   H.2 = overlay('System Id', H.2, 3)                                   01230856
   H.2 = overlay('Description', H.2, 15)                                01230956
   H.2 = overlay('SMF Id', H.2, 50)                                     01231056
   H.2 = overlay('SubSystem', H.2, 94)                                  01231156
   H.2 = overlay('RCF Command', H.2, 107)                               01231256
   H.3 = ' 'copies('_',131)                                             01231356
   H.4 = '0'                                                            01231456
                                                                        01231556
   Call TOC 1, 'Managed Systems'                                        01231656
   m = 0                                                                01231857
   Do i = 1 to SY.0                                                     01231957
      m = m + 1                                                         01232057
      M.m = ''                                                          01232157
      M.m = overlay(SY.i.SID, M.m, 3)                                   01232257
      M.m = overlay(SY.i.SDESC, M.m, 15)                                01232357
      M.m = overlay(SY.i.SSMF, M.m, 50)                                 01232457
      M.m = overlay(SY.i.SUBSYS, M.m, 94)                               01232557
      M.m = overlay(SY.i.SRCF, M.m, 107)                                01232657
      End                                                               01232757
                                                                        01232857
   Do i = 1 to m                                                        01232957
      Call Put(M.i)                                                     01233057
      End                                                               01233157
                                                                        01233257
   return                                                               01233357
                                                                        01233457
                                                                        01233557
ListResourcePredecessor: Procedure expose (Globals) RS. LID H. TOC.     01233657
                                                                        01233757
   H.NEWREPORT = 1                                                      01233857
   H.0 = 5                                                              01234032
   H.1 = '1'                                                            01235032
   H.1 = overlay('Resource Successor List for Profile' Profile, H.1, 2) 01236032
   H.2 = '-'                                                            01237032
   H.2 = overlay('Predecessor', H.2, 88)                                01238032
   H.2 = overlay('Check', H.2, 102)                                     01239032
   H.2 = overlay('Notify', H.2, 112)                                    01239132
   H.3 = ''                                                             01239232
   H.3 = overlay('Resource Name', H.3, 3)                               01239332
   H.3 = overlay('Group Name', H.3, 32)                                 01239432
   H.3 = overlay('Description', H.3, 46)                                01239532
   H.3 = overlay('Wait Time', H.3, 88)                                  01239632
   H.3 = overlay('Exit', H.3, 102)                                      01239732
   H.3 = overlay('Exit', H.3, 112)                                      01239832
   H.3 = overlay('System', H.3, 123)                                    01239932
   H.4 = ' 'copies('_',131)                                             01240032
   H.5 = '0'                                                            01240132
                                                                        01240232
   Call TOC 1, 'Resource Successor List'                                01240356
   o = 3                                                                01240432
   m = 0                                                                01240532
   Do i = 1 to RS.0                                                     01240632
      If RS.i.PR.0 = 0 then do                                          01240732
         RS.i.Status = 1                                                01240832
         m = m + 1                                                      01240932
         M.m = ''                                                       01241032
         M.m = overlay(RS.i.RNAME, M.m, o)                              01241132
         M.m = overlay(RS.i.GROUP, M.m, 32)                             01241232
         M.m = overlay(RS.i.DESC, M.m, 46)                              01241332
         M.m = overlay(RS.i.PREDWT, M.m, 88)                            01241432
         M.m = overlay(RS.i.CEXIT, M.m, 102)                            01241532
         M.m = overlay(RS.i.NEXIT, M.m, 112)                            01241632
         M.m = overlay(RS.i.SYSID, M.m, 123)                            01241732
                                                                        01241832
         Call ListSuccessor i o                                         01241932
         End                                                            01242032
      End                                                               01242132
                                                                        01242232
   Do i = 1 to m                                                        01242332
      Call Put(M.i)                                                     01242432
      End                                                               01242532
                                                                        01242632
   call ResetStatus                                                     01242732
   return                                                               01242832
                                                                        01242932
                                                                        01243032
ListSuccessor: Procedure expose (Globals) RS. m M.                      01244057
                                                                        01250000
   parse arg rs o                                                       01260000
                                                                        01270000
   Do i = 1 to RS.rs.SU.0                                               01280000
      s = RS.rs.SU.i                                                    01290000
      if Rs.s.Status = 0 then do                                        01300000
         if CheckPredecessor(s) then do                                 01310000
            m = m + 1                                                   01320000
            M.m = ''                                                    01330000
            M.m = overlay(copies('.',o-2), M.m, 3)                      01340000
            M.m = overlay(RS.s.RNAME, M.m, o+1)                         01350000
            M.m = overlay(RS.s.GROUP, M.m, 32)                          01360000
            M.m = overlay(RS.s.DESC, M.m, 46)                           01370000
            M.m = overlay(RS.s.PREDWT, M.m, 88)                         01380000
            M.m = overlay(RS.s.CEXIT, M.m, 102)                         01390000
            M.m = overlay(RS.s.NEXIT, M.m, 112)                         01400000
            M.m = overlay(RS.s.SYSID, M.m, 123)                         01410000
            RS.s.Status = 1                                             01420000
            call ListSuccessor s o+1                                    01430000
            End                                                         01440000
         End                                                            01450000
      End                                                               01460000
                                                                        01470000
   Return                                                               01480000
                                                                        01490000
                                                                        01500000
ListResourcePredSucc: Procedure expose (Globals) RS. LID H. TOC.        01510057
                                                                        01520000
   H.NEWREPORT = 1                                                      01530000
   H.0 = 5                                                              01540000
   H.1 = '1'                                                            01550000
   H.1 = overlay('Resource Successor/Predecessor List for Profile',     01560000
                  Profile, H.1, 2)                                      01570000
   H.2 = '-'                                                            01580000
   H.2 = overlay('Predecessor', H.2, 38)                                01590000
   H.3 = ''                                                             01600000
   H.3 = overlay('Resource Name', H.3, 3)                               01610000
   H.3 = overlay('Predecessor', H.3, 24)                                01620000
   H.3 = overlay('Wait Time', H.3, 38)                                  01630000
   H.3 = overlay('Group Name', H.3, 52)                                 01640000
   H.3 = overlay('Description', H.3, 66)                                01650000
   H.4 = ' 'copies('_',131)                                             01660000
   H.5 = '0'                                                            01670000
                                                                        01680000
   Call TOC 1, 'Resource Successor/Predecessor List'                    01681056
   o = 3                                                                01690000
   m = 0                                                                01700000
   Do i = 1 to RS.0                                                     01710000
      If RS.i.PR.0 = 0 then do                                          01720000
         RS.i.Status = 1                                                01730000
         m = m + 1                                                      01740000
         M.m = ''                                                       01750000
         M.m = overlay(RS.i.RNAME, M.m, o)                              01760000
         M.m = overlay(RS.i.PREDWT, M.m, 38)                            01770000
         M.m = overlay(RS.i.GROUP, M.m, 52)                             01780000
         M.m = overlay(RS.i.DESC, M.m, 66)                              01790000
                                                                        01800000
         Call ListSuccPred i o                                          01810000
         End                                                            01820000
      End                                                               01830000
                                                                        01840000
   Do i = 1 to m                                                        01850000
      Call Put(M.i)                                                     01860000
      End                                                               01870000
                                                                        01880000
   call ResetStatus                                                     01890000
   return                                                               01900000
                                                                        01910000
                                                                        01920000
ListSuccPred: Procedure expose (Globals) RS. m M.                       01930057
                                                                        01940000
   parse arg rs o                                                       01950000
                                                                        01960000
   Do i = 1 to RS.rs.SU.0                                               01970000
      s = RS.rs.SU.i                                                    01980000
      if Rs.s.Status = 0 then do                                        01990000
         if CheckPredecessor(s) then do                                 02000000
            m = m + 1                                                   02010000
            M.m = ''                                                    02020000
            M.m = overlay(copies('.',o-2), M.m, 3)                      02030000
            M.m = overlay(RS.s.RNAME, M.m, o+1)                         02040000
            M.m = overlay(RS.s.PREDWT, M.m, 38)                         02050000
            M.m = overlay(RS.s.GROUP, M.m, 52)                          02060000
            M.m = overlay(RS.s.DESC, M.m, 66)                           02070000
            RS.s.Status = 1                                             02080000
            call ListPredecessor s o rs                                 02090000
            call ListSuccPred s o+1                                     02100000
            End                                                         02110000
         End                                                            02120000
      End                                                               02130000
                                                                        02140000
   Return                                                               02150000
                                                                        02160000
                                                                        02170000
ListPredecessor: Procedure expose (Globals) RS. m M.                    02180057
                                                                        02190000
   parse arg rs o omit                                                  02200000
                                                                        02210000
   Do i = 1 to RS.rs.PR.0                                               02220000
      p = RS.rs.PR.i                                                    02230000
    /*if p = omit then return*/                                         02240000
      m = m + 1                                                         02250000
      M.m = ''                                                          02260000
      M.m = overlay(copies('.',o-2), M.m, 3)                            02270000
    /*M.m = overlay(copies('+',24-o-2), M.m, o)*/                       02280000
      M.m = overlay(RS.p.RNAME, M.m, 24)                                02290000
      End                                                               02300000
                                                                        02310000
   Return                                                               02320000
                                                                        02330000
                                                                        02340000
CheckPredecessor: Procedure expose (Globals) RS.                        02350057
                                                                        02360000
   parse arg rs                                                         02370000
                                                                        02380000
   Do i = 1 to RS.rs.PR.0                                               02390000
      p = RS.rs.PR.i                                                    02400000
      if RS.p.Status = 0 then return 0                                  02410000
      End                                                               02420000
   return 1                                                             02430000
                                                                        02440000
                                                                        02450000
ResetStatus: Procedure expose (Globals) RS.                             02460057
                                                                        02470000
   do i = 1 to RS.0                                                     02480000
      RS.i.Status = 0                                                   02490000
      end                                                               02500000
                                                                        02510000
   return                                                               02520000
                                                                        02530000
                                                                        02540000
ListResourceDefinition: Procedure expose (Globals) RS. H. XID TOC. MBR. 02550057
                                                                        02560000
   H.NEWREPORT = 1                                                      02570000
   H.0 = 3                                                              02580000
   H.1 = '1'                                                            02590000
   H.1 = overlay('Resource Definitions for Profile' Profile, H.1, 87)   02600056
   H.2 = '-'copies('_',131)                                             02610000
   H.3 = '0'                                                            02620000
                                                                        02630000
   Call TOC 1, 'Resource Definitions'                                   02631056
   Do rs = 1 to RS.0                                                    02640000
      Call FormatRS rs                                                  02650000
                                                                        02660000
      Do p = 1 to max(RS.rs.PR.0, RS.rs.SU.0)                           02670000
         call FormatPRSU rs p                                           02680000
         End                                                            02690000
                                                                        02700000
      Do r = 1 to RS.rs.RE.0                                            02710000
         call FormatRE rs r                                             02720000
         End                                                            02730000
                                                                        02740000
/*    Do a = 1 to RS.rs.AC.0                                            02750000
         call FormatAC rs a                                             02760000
         Do m = 1 to RS.rs.AM.0                                         02770000
            if RS.rs.AC.a.ACTION = RS.rs.AM.m.ACTION,                   02780000
             & RS.rs.AC.a.APARM = RS.rs.AM.m.APARM then,                02790000
               call FormatAM rs m                                       02800000
            End                                                         02810000
         End */                                                         02820000
                                                                        02830000
      RS.EXECNAME = ''                                                  02840000
      Do a = 1 to RS.rs.AC.0                                            02850000
         call FormatAC rs a                                             02860000
         Do m = 1 to RS.rs.AC.a.AM.0                                    02870000
            call FormatAM rs a m                                        02880000
            End                                                         02890000
         End                                                            02900000
                                                                        02910000
      Do r = 1 to RS.rs.SC.0                                            02920000
         call FormatSC rs r                                             02930000
         End                                                            02940000
                                                                        02950000
                                                                        02960000
      If RS.EXECNAME <> '' Then Do                                      02970007
         M. = ''                                                        02972107
         M.0 = 3                                                        02972207
         M.1 = '-'copies('_',131)                                       02972307
         M.2 = '0'                                                      02972407
         M.2 = overlay('Automation EXEC', M.2, 6)                       02972507
         M.2 = overlay(RS.EXECNAME, M.2, 24 )                           02972608
         M.3 = '-'                                                      02972907
                                                                        02973007
         Do i = 1 to M.0                                                02973107
            Call Put(M.i)                                               02973207
            End                                                         02973307
                                                                        02973407
         eName = strip(RS.EXECNAME)                                     02973553
         If MBR.eName <> 0 Then Do                                      02973750
            M. = ''                                                     02974148
            M.0 = 2                                                     02974248
            M.1 = '- '                                                  02974348
            M.2 = '0  see Resource Definition' MBR.eName                02974448
            Do i = 1 to M.0                                             02974548
               Call Put(M.i)                                            02974648
               End                                                      02974748
            End                                                         02974848
         Else Do                                                        02974948
            MBR.eName = RS.rs.RNAME                                     02975048
            Call FormatExec RS.EXECNAME                                 02975148
            End                                                         02976048
         End                                                            02980007
      End                                                               02981007
   Return                                                               02990000
                                                                        03000000
                                                                        03010000
ListExec: Procedure expose (Globals) RS. XID H. TOC. MBR.               03020057
                                                                        03030001
   parse arg Pattern, Title                                             03040001
                                                                        03041051
   H.NEWREPORT = 1                                                      03060001
   H.0 = 4                                                              03070028
   H.1 = '1'                                                            03080001
   H.1 = overlay(Title, H.1, 2)                                         03090005
   H.2 = ' '                                                            03100028
   H.3 = '0'copies('_',131)                                             03101028
   H.4 = '0'                                                            03110028
                                                                        03120001
   M. = ''                                                              03121007
   M.0 = 3                                                              03122007
   M.1 = '- '                                                           03123007
   M.2 = '0'                                                            03124007
   M.3 = '-'                                                            03127007
                                                                        03129307
   Call TOC 1, Title                                                    03129409
   ExecName = ''                                                        03130001
   "ISPEXEC LMMLIST DATAID(&XID)",                                      03140001
                   "OPTION(LIST)",                                      03150001
                   "MEMBER(EXECNAME)",                                  03160002
                   "PATTERN("Pattern")"                                 03170001
                                                                        03180001
   If RC = 0 Then Do Until RC > 4                                       03191007
      eName = strip(ExecName)                                           03191153
      If Pattern >< '*',                                                03191344
       ! (Pattern = '*' & MBR.eName = 0) Then Do                        03191454
         MBR.eName = 1                                                  03191554
         H.2 = overlay(left(ExecName,8), H.2, 6)                        03191744
         M.2 = overlay(left(ExecName,8), M.2, 6 )                       03191844
         Do i = 1 to M.0                                                03191944
            Call Put(M.i)                                               03192044
            End                                                         03192144
         M.1 = '-'copies('_',131)                                       03192244
         Call TOC 2, ExecName                                           03192344
         H.2 = overlay("(continued)", H.2, 16)                          03193044
         Call FormatExec ExecName                                       03200044
         End                                                            03201044
      "ISPEXEC LMMLIST DATAID(&XID)",                                   03210007
                      "OPTION(LIST)",                                   03220007
                      "MEMBER(EXECNAME)"                                03230007
      End                                                               03241007
                                                                        03250001
   "ISPEXEC LMMLIST DATAID(&XID)",                                      03260001
                   "OPTION(FREE)"                                       03270001
                                                                        03280001
   Return                                                               03290001
                                                                        03300001
                                                                        03310001
FormatRS: Procedure expose (Globals) RS. LID H. TOC.                    03320057
                                                                        03330000
   parse arg rs                                                         03340000
                                                                        03350000
   RSRNAME  = RS.rs.RNAME                                               03360000
   RSACTS   = RS.rs.ACTS                                                03370000
   RSALACT  = RS.rs.ALACT                                               03380000
   RSALACTP = RS.rs.ALACTP                                              03390000
   RSALWAYS = RS.rs.ALWAYS                                              03400000
   RSCAL    = RS.rs.CAL                                                 03410000
   RSCEXIT  = RS.rs.CEXIT                                               03420000
   RSCLASS  = RS.rs.CLASS                                               03430000
   RSDESC   = RS.rs.DESC                                                03440000
   RSGROUP  = RS.rs.GROUP                                               03450000
   RSMESS   = RS.rs.MESS                                                03460000
   RSNEXIT  = RS.rs.NEXIT                                               03470000
   RSNGROUP = RS.rs.NGROUP                                              03480000
   RSPREDS  = RS.rs.PREDS                                               03490000
   RSPREDWT = RS.rs.PREDWT                                              03500000
   RSRCVR   = RS.rs.RCVR                                                03510000
   RSRETLIM = RS.rs.RETLIM                                              03520000
   RSRETPRD = RS.rs.RETPRD                                              03530000
   RSSCHED  = RS.rs.SCHED                                               03540000
   RSSTPWRN = RS.rs.STPWRN                                              03550000
   RSSYSID  = RS.rs.SYSID                                               03560000
   RSTASK   = RS.rs.TASK                                                03570000
   RSTYPE   = RS.rs.TYPE                                                03580000
   RSVER    = RS.rs.VER                                                 03590000
                                                                        03600000
   Call TOC 2, RSRNAME                                                  03601009
   H.1 = overlay(left(RSRNAME,12), H.1, 2)                              03610000
                                                                        03620000
   M. = ''                                                              03630000
   M.0 = 7                                                              03640000
   M.1 = '1'                                                            03650000
   M.1 = overlay(RSRNAME, M.1, 2 )                                      03660000
   M.1 = overlay('Description:' RSDESC, M.1, 16)                        03670000
   M.1 = overlay('Profile:' Profile, M.1, 104)                          03680000
   M.2 = overlay('  System Id:' RSSYSID, M.2, 16)                       03690000
   M.3 = overlay('  Task Name:' RSTASK, M.3, 16)                        03700000
   M.4 = overlay(' Group Name:' RSGROUP, M.4, 16)                       03710000
   M.5 = overlay(' Class Name:' RSCLASS, M.5, 16)                       03720000
   M.6 = overlay(' Predecessor Wait Time:' RSPREDWT, M.6, 16)           03730000
   M.7 = overlay('          Warning Time:' RSSTPWRN, M.7, 16)           03740000
                                                                        03750000
   M.2 = overlay(' Calendar:' RSCAL, M.2, 38)                           03760000
                                                                        03770000
   M.4 = overlay('   Check Exit:' RSCEXIT, M.4, 60)                     03780000
   M.5 = overlay('  Notify Exit:' RSNEXIT,  M.5, 60)                    03790000
   M.6 = overlay(' Notify Group:' RSNGROUP, M.6, 60)                    03800000
                                                                        03810000
   M.3 = overlay('        Always Active:' RSALWAYS, M.3, 90)            03820000
   M.4 = overlay('      Always Activity:' RSALACT,  M.4, 90)            03830000
   M.5 = overlay('   Activity Qualifier:' RSALACTP, M.5, 90)            03840000
   M.6 = overlay(' Recovery Retry Limit:' RSRETLIM, M.6, 90)            03850000
   M.7 = overlay('        Within Period:' RSRETPRD, M.7, 90)            03860000
                                                                        03870000
   Do i = 1 to M.0                                                      03880000
      Call Put(M.i)                                                     03890000
      End                                                               03900000
   Return                                                               03910000
                                                                        03920000
                                                                        03930000
FormatAC: Procedure expose (Globals) RS. LID H. TOC.                    03940057
                                                                        03950000
   parse arg rs a                                                       03960000
                                                                        03970000
   ACACTION = RS.rs.AC.a.ACTION                                         03980000
   ACAPARM  = RS.rs.AC.a.APARM                                          03990000
   ACACTCMD = RS.rs.AC.a.ACTCMD                                         04000000
   ACFAIL   = RS.rs.AC.a.FAIL                                           04010000
   ACSUCCSS = RS.rs.AC.a.SUCCSS                                         04020000
   ACTIME   = RS.rs.AC.a.TIME                                           04030000
   ACTRIES  = RS.rs.AC.a.TRIES                                          04040000
                                                                        04050000
   If a = 1 Then Do                                                     04060000
      If word(ACACTCMD,1) = 'EX',                                       04070000
       ! word(ACACTCMD,1) = 'EXEC' Then RS.EXECNAME = word(ACACTCMD,2)  04080000
      End                                                               04090000
                                                                        04100000
   M. = ''                                                              04110000
   M.0 = 5                                                              04120000
                                                                        04130000
   If a = 1 then do                                                     04140000
      m = 1                                                             04150000
      M.1 = '0'                                                         04160000
      M.1 = overlay('Activities', M.1, 6)                               04170000
      M.1 = overlay(copies('_',132),M.1, 17)                            04180000
      End                                                               04190000
   Else m = 2                                                           04200000
                                                                        04210000
                                                                        04220000
   M.2 = '0'                                                            04230000
   M.2 = overlay(ACACTION, M.2, 9)                                      04240000
   M.2 = overlay(ACAPARM, M.2, 15)                                      04250000
   M.2 = overlay(' Timeout:' ACTIME, M.2, 70)                           04260000
   M.2 = overlay(' Retries:' ACTRIES, M.2, 85)                          04270000
   M.3 = overlay('          Process:' ACACTCMD, M.3, 12)                04280000
   M.4 = overlay('  Success Process:' ACSUCCSS, M.4, 12)                04290000
   M.5 = overlay('  Failure Process:' ACFAIL, M.5, 12)                  04300000
                                                                        04310000
   Do i = m to M.0                                                      04320000
      Call Put(M.i)                                                     04330000
      End                                                               04340000
   Return                                                               04350000
                                                                        04360000
                                                                        04370000
FormatAM: Procedure expose (Globals) RS. LID H. TOC.                    04380057
                                                                        04390000
   parse arg rs a i                                                     04400000
                                                                        04410000
   a = RS.rs.AC.a.AM.i                                                  04420000
                                                                        04430000
   AMACTION = RS.rs.AM.a.ACTION                                         04440000
   AMAPARM  = RS.rs.AM.a.APARM                                          04450000
   AMTEXT   = RS.rs.AM.a.TEXT                                           04460000
   AMJOBNM  = RS.rs.AM.a.JOBNM                                          04470000
   AMSYSID  = RS.rs.AM.a.SYSID                                          04480000
   AMFLAG   = RS.rs.AM.a.FLAG                                           04490000
                                                                        04500000
   M. = ''                                                              04510000
   M.0 = 2                                                              04520000
                                                                        04530000
   If i = 1 then do                                                     04540000
      m = 1                                                             04550000
      M.1 = '0'                                                         04560000
      M.1 = overlay('Activity Messages',M.1, 14)                        04570000
      M.1 = overlay(copies('_',132),M.1, 32)                            04580000
      M.1 = overlay(' Jobname ', M.1, 98)                               04590000
      M.1 = overlay(' Sysid ', M.1, 109)                                04600000
      M.1 = overlay(' Flag ', M.1, 118)                                 04610000
      M.2 = overlay('0', M.2, 1)                                        04620000
      End                                                               04630000
   Else m = 2                                                           04640000
                                                                        04650000
                                                                        04660000
   M.2 = overlay(AMTEXT, M.2, 17)                                       04670000
   M.2 = overlay(AMJOBNM, M.2, 99)                                      04680000
   M.2 = overlay(AMSYSID, M.2, 110)                                     04690000
   M.2 = overlay(AMFLAG, M.2, 119)                                      04700000
                                                                        04710000
   Do i = m to M.0                                                      04720000
      Call Put(M.i)                                                     04730000
      End                                                               04740000
   Return                                                               04750000
                                                                        04760000
                                                                        04770000
FormatSC: Procedure expose (Globals) RS. LID H. TOC.                    04780057
                                                                        04790000
   parse arg rs s                                                       04800000
                                                                        04810000
   SCDATEFR = RS.rs.SC.s.DATEFR                                         04820000
   SCDAYFR  = RS.rs.SC.s.DAYFR                                          04830000
   SCTIMEFR = RS.rs.SC.s.TIMEFR                                         04840000
   SCACTFRM = RS.rs.SC.s.ACTFRM                                         04850000
   SCACTFRP = RS.rs.SC.s.ACTFRP                                         04860000
   SCLATEFR = RS.rs.SC.s.LATEFR                                         04870000
   SCDATETO = RS.rs.SC.s.DATETO                                         04880000
   SCDAYTO  = RS.rs.SC.s.DAYTO                                          04890000
   SCTIMETO = RS.rs.SC.s.TIMETO                                         04900000
   SCACTTO  = RS.rs.SC.s.ACTTO                                          04910000
   SCACTTOP = RS.rs.SC.s.ACTTOP                                         04920000
   SCLATETO = RS.rs.SC.s.LATETO                                         04930000
   SCDAYTOR = RS.rs.SC.s.DAYTOR                                         04940000
   SCCALNAM = RS.rs.SC.s.CALNAM                                         04950000
                                                                        04960000
   M. = ''                                                              04970000
   M.0 = 2                                                              04980000
                                                                        04990000
   If s = 0 then do                                                     05000000
      m = 1                                                             05010000
      M.1 = '0'                                                         05020000
      M.1 = overlay('Schedule Information',M.1, 6)                      05030000
      M.1 = overlay(copies('_',132),M.1, 27)                            05040000
      M.1 = overlay(' Order ', M.1, 42)                                 05050000
      M.1 = overlay(' DayType/Date ', M.1, 51)                          05060000
      M.1 = overlay(' Time ', M.1, 68)                                  05070000
      M.1 = overlay(' Late Time ', M.1, 80)                             05080000
      M.1 = overlay(' Activity ', M.1, 95)                              05090000
      M.1 = overlay(' Qualifier ', M.1, 104)                            05100000
      M.2 = overlay('0', M.2, 1)                                        05110000
      End                                                               05120000
   Else m = 2                                                           05130000
                                                                        05140000
                                                                        05150000
   M.2 = overlay(SCDAYTOR, M.2, 43)                                     05160000
   M.2 = overlay(strip(SCDAYFR SCDATEFR), M.2, 52)                      05170000
   M.2 = overlay(SCTIMEFR, M.2, 69)                                     05180000
   M.2 = overlay(SCLATEFR, M.2, 81)                                     05190000
   M.2 = overlay(SCACTFRM, M.2, 96)                                     05200000
   M.2 = overlay(SCACTFRP, M.2, 105)                                    05210000
                                                                        05220000
   Do i = 1 to M.0                                                      05230000
      Call Put(M.i)                                                     05240000
      End                                                               05250000
   Return                                                               05260000
                                                                        05270000
FormatRE: Procedure expose (Globals) RS. LID H. TOC.                    05280057
                                                                        05290000
   parse arg rs r                                                       05300000
                                                                        05310000
   REACTION = RS.rs.RE.r.ACTION                                         05320000
   REPARM   = RS.rs.RE.r.APARM                                          05330000
   RETEXT   = RS.rs.RE.r.TEXT                                           05340000
   REJOBNM  = RS.rs.RE.r.JOBNM                                          05350000
   RESYSID  = RS.rs.RE.r.SYSID                                          05360000
                                                                        05370000
   M. = ''                                                              05380000
   M.0 = 2                                                              05390000
                                                                        05400000
   If r = 1 then do                                                     05410000
      m = 1                                                             05420000
      M.1 = '0'                                                         05430000
      M.1 = overlay('Recovery Messages', M.1, 6)                        05440000
      M.1 = overlay(copies('_',132),M.1, 24)                            05450000
      M.1 = overlay(' Jobname ', M.1, 105)                              05460000
      M.1 = overlay(' Sysid ', M.1, 116)                                05470000
      M.2 = overlay('0', M.2, 1)                                        05480000
      End                                                               05490000
   Else m = 2                                                           05500000
                                                                        05510000
   M.2 = overlay(REACTION, M.2, 9)                                      05520000
   M.2 = overlay(REPARM, M.2, 15)                                       05530000
   M.2 = overlay(RETEXT, M.2, 36)                                       05540000
   M.2 = overlay(REJOBNM, M.2, 106)                                     05550000
   M.2 = overlay(RESYSID, M.2, 117)                                     05560000
                                                                        05570000
   Do i = m to M.0                                                      05580000
      Call Put(M.i)                                                     05590000
      End                                                               05600000
   Return                                                               05610000
                                                                        05620000
FormatPR: Procedure expose (Globals) RS. LID H. TOC.                    05630057
                                                                        05640000
   parse arg rs p                                                       05650000
                                                                        05660000
   i = RS.rs.PR.p                                                       05670000
   PRPNAME = RS.i.RNAME                                                 05680000
   PRSUCC  = RS.rs.PR.p.SUCC                                            05690000
                                                                        05700000
   M. = ''                                                              05710000
   M.0 = 2                                                              05720000
                                                                        05730000
   If p = 1 then do                                                     05740000
      m = 1                                                             05750000
      M.1 = '0'                                                         05760000
      M.1 = overlay('Predecessors', M.1, 6)                             05770000
      M.1 = overlay(copies('_',12),M.1, 19)                             05780000
      M.2 = overlay('0', M.2, 1)                                        05790000
      End                                                               05800000
   Else m = 2                                                           05810000
                                                                        05820000
                                                                        05830000
   M.2 = overlay(PRPNAME, M.2, 9)                                       05840000
   M.2 = overlay(PRSUCC, M.2, 19)                                       05850000
                                                                        05860000
   Do i = m to M.0                                                      05870000
      Call Put(M.i)                                                     05880000
      End                                                               05890000
   Return                                                               05900000
                                                                        05910000
                                                                        05920000
FormatPRSU: Procedure expose (Globals) RS. LID H. TOC.                  05930057
                                                                        05940000
   Parse arg rs p                                                       05950000
                                                                        05960000
   M. = ''                                                              05970000
   M.0 = 2                                                              05980000
                                                                        05990000
   If p = 1 then do                                                     06000000
      m = 1                                                             06010000
      M.1 = '0'                                                         06020000
      If Rs.rs.PR.0 > 0 then do                                         06030000
         M.1 = overlay('Predecessors', M.1, 6)                          06040000
         M.1 = overlay(copies('_',12),M.1, 19)                          06050000
         End                                                            06060000
      If Rs.rs.SU.0 > 0 then do                                         06070000
         M.1 = overlay('Successors', M.1, 50)                           06080000
         M.1 = overlay(copies('_',12),M.1, 61)                          06090000
         End                                                            06100000
      M.2 = overlay('0', M.2, 1)                                        06110000
      End                                                               06120000
   Else m = 2                                                           06130000
                                                                        06140000
   If p <= Rs.rs.PR.0 then do                                           06150000
      i = RS.rs.PR.p                                                    06160000
      PRPNAME = RS.i.RNAME                                              06170000
      PRSUCC  = RS.rs.PR.p.SUCC                                         06180000
      PRSMFID = RS.rs.PR.p.SMFID                                        06181042
      M.2 = overlay(PRPNAME, M.2, 9)                                    06190000
      M.2 = overlay(PRSMFID, M.2, 19)                                   06200042
      M.2 = overlay(PRSUCC, M.2, 29)                                    06201042
      End                                                               06210000
                                                                        06220000
   If p <= Rs.rs.SU.0 then do                                           06230000
      i = RS.rs.SU.p                                                    06240000
      PRSNAME = RS.i.RNAME                                              06250000
      M.2 = overlay(PRSNAME, M.2, 53)                                   06260000
      End                                                               06270000
                                                                        06280000
   Do i = m to M.0                                                      06290000
      Call Put(M.i)                                                     06300000
      End                                                               06310000
   Return                                                               06320000
                                                                        06330000
                                                                        06340000
FormatExec: Procedure expose (Globals) RS. LID XID H. TOC.              06350057
                                                                        06360000
   If SOURCE = "N" Then Return                                          06361058
                                                                        06362058
   Parse arg ExecName                                                   06370007
                                                                        06380000
   "ISPEXEC LMMFIND DATAID(&XID)",                                      06390000
                   "MEMBER("ExecName")"                                 06400000
   If RC = 0 Then Do Until (RC > 0)                                     06410007
      "ISPEXEC LMGET DATAID(&XID)",                                     06550007
                    "MODE(INVAR)",                                      06560007
                    "DATALOC(EXECLINE)",                                06570007
                    "DATALEN(EXECLEN)",                                 06580007
                    "MAXLEN(123)"                                       06590007
      IF RC = 0 Then Call Put(copies(' ',15) !! EXECLINE)               06600030
      End                                                               06620000
                                                                        06630000
   Return                                                               06640000
                                                                        06650000
                                                                        06660000
LoadIspfTables: Procedure expose (Globals) RS. SY.                      06670057
                                                                        06680000
   parse upper arg Profile .                                            06690000
                                                                        06700000
   TABSY = 'KAOKXSYT'                                                   06710032
   TABRS = Profile !! 'RS'                                              06711032
   TABAC = Profile !! 'AC'                                              06720000
   TABAM = Profile !! 'AM'                                              06730000
   TABRE = Profile !! 'RE'                                              06740000
   TABPR = Profile !! 'PR'                                              06750000
   TABEV = Profile !! 'EV'                                              06760000
   TABDO = Profile !! 'DO'                                              06770000
   TABSC = Profile !! 'SC'                                              06780000
                                                                        06790000
                                                                        06800000
   "ISPEXEC TBOPEN "TABSY" NOWRITE"                                     06810032
   "ISPEXEC TBTOP "TABSY                                                06820032
   "ISPEXEC TBSKIP "TABSY                                               06830032
   sy = 0                                                               06840032
   If RC = 0 Then Do Until RC > 0                                       06850035
      sy = sy + 1                                                       06860032
      SY.sy.SID    = SYSID                                              06970037
      SY.sy.SDESC  = SYSDESC                                            06980037
      SY.sy.SSMF   = SYSSMF                                             06990037
      SY.sy.SUBSYS = SYSUBSYS                                           07000037
      SY.sy.SRCF   = SYSRCF                                             07010037
      SY.sy.SVER   = SYSVER                                             07020037
      "ISPEXEC TBSKIP "TABSY                                            07210032
      End                                                               07220000
   SY.0 = sy                                                            07230032
   DROP SYSID                                                           07231041
   "ISPEXEC TBEND "TABSY                                                07240032
                                                                        07250000
   "ISPEXEC TBOPEN "TABRS" NOWRITE"                                     07253032
   "ISPEXEC TBTOP "TABRS                                                07254032
   "ISPEXEC TBSKIP "TABRS                                               07255032
   rs = 0                                                               07256032
   If rc = 0 then do until rc > 0                                       07257032
      rs = rs + 1                                                       07258032
      RS.rsrname.Index = rs                                             07259032
      RS.rs.Status = 0                                                  07259132
      RS.rs.SU.0 = 0     /* Successor */                                07259232
      RS.rs.RE.0 = 0                                                    07259332
      RS.rs.AC.0 = 0                                                    07259432
      RS.rs.AM.0 = 0                                                    07259532
      RS.rs.PR.0 = 0                                                    07259632
      RS.rs.EV.0 = 0                                                    07259732
      RS.rs.DO.0 = 0                                                    07259832
      RS.rs.SC.0 = 0                                                    07259932
      RS.rs.RNAME  = RSRNAME                                            07260032
      RS.rs.ACTS   = RSACTS                                             07260132
      RS.rs.ALACT  = RSALACT                                            07260232
      RS.rs.ALACTP = RSALACTP                                           07260332
      RS.rs.ALWAYS = RSALWAYS                                           07260432
      RS.rs.CAL    = RSCAL                                              07260532
      RS.rs.CEXIT  = RSCEXIT                                            07260632
      RS.rs.CLASS  = RSCLASS                                            07260732
      RS.rs.DESC   = RSDESC                                             07260832
      RS.rs.GROUP  = RSGROUP                                            07260932
      RS.rs.MESS   = RSMESS                                             07261032
      RS.rs.NEXIT  = RSNEXIT                                            07261132
      RS.rs.NGROUP = RSNGROUP                                           07261232
      RS.rs.PREDS  = RSPREDS                                            07261332
      RS.rs.PREDWT = RSPREDWT                                           07261432
      RS.rs.RCVR   = RSRCVR                                             07261532
      RS.rs.RETLIM = RSRETLIM                                           07261632
      RS.rs.RETPRD = RSRETPRD                                           07261732
      RS.rs.SCHED  = RSSCHED                                            07261832
      RS.rs.STPWRN = RSSTPWRN                                           07261932
      RS.rs.SYSID  = RSSYSID                                            07262032
      RS.rs.TASK   = RSTASK                                             07262132
      RS.rs.TYPE   = RSTYPE                                             07262232
      RS.rs.VER    = RSVER                                              07262332
      "ISPEXEC TBSKIP "TABRS                                            07262432
      End                                                               07262532
   RS.0 = rs                                                            07262632
   "ISPEXEC TBEND "TABRS                                                07262732
                                                                        07262832
   "ISPEXEC TBOPEN "TABRE" NOWRITE"                                     07263032
   "ISPEXEC TBTOP "TABRE                                                07270000
   "ISPEXEC TBSKIP "TABRE                                               07280000
   If rc = 0 then do until rc > 0                                       07290000
      if symbol('RS.'rename'.Index') = 'VAR' then do                    07300000
         rs = RS.rename.Index                                           07310000
                                                                        07320000
         RS.rs.RE.0 = RS.rs.RE.0 + 1                                    07330000
         i = RS.rs.RE.0                                                 07340000
                                                                        07350000
         RS.rs.RE.i.TASK   = RETASK                                     07360000
         RS.rs.RE.i.TEXT   = RETEXT                                     07370000
         RS.rs.RE.i.JOBNM  = REJOBNM                                    07380000
         RS.rs.RE.i.SYSID  = RESYSID                                    07390000
         RS.rs.RE.i.ACTION = REACTION                                   07400000
         RS.rs.RE.i.APARM  = REPARM                                     07410000
         End                                                            07420000
      "ISPEXEC TBSKIP "TABRE                                            07430000
      End                                                               07440000
   "ISPEXEC TBEND "TABRE                                                07450000
                                                                        07460000
   "ISPEXEC TBOPEN "TABAC" NOWRITE"                                     07470000
   "ISPEXEC TBTOP "TABAC                                                07480000
   "ISPEXEC TBSKIP "TABAC                                               07490000
   If rc = 0 then do until rc > 0                                       07500000
      if symbol('RS.'acrname'.Index') = 'VAR' then do                   07510000
         rs = RS.acrname.Index                                          07520000
                                                                        07530000
         RS.rs.AC.0 = RS.rs.AC.0 + 1                                    07540000
         i = RS.rs.AC.0                                                 07550000
                                                                        07560000
         RS.rs.AC.i.ACTION = ACACTION                                   07570000
         RS.rs.AC.i.APARM  = ACAPARM                                    07580000
         RS.rs.AC.i.ACTCMD = ACACTCMD                                   07590000
         RS.rs.AC.i.FAIL   = ACFAIL                                     07600000
         RS.rs.AC.i.SUCCSS = ACSUCCSS                                   07610000
         RS.rs.AC.i.TIME   = ACTIME                                     07620000
         RS.rs.AC.i.TRIES  = ACTRIES                                    07630000
         RS.rs.AC.i.AM.0 = 0                                            07640000
         End                                                            07650000
      "ISPEXEC TBSKIP "TABAC                                            07660000
      End                                                               07670000
   "ISPEXEC TBEND "TABAC                                                07680000
                                                                        07690000
   "ISPEXEC TBOPEN "TABAM" NOWRITE"                                     07700000
   "ISPEXEC TBTOP "TABAM                                                07710000
   "ISPEXEC TBSKIP "TABAM                                               07720000
   If rc = 0 then do until rc > 0                                       07730000
      rs = RS.amrname.Index                                             07740000
                                                                        07750000
      RS.rs.AM.0 = RS.rs.AM.0 + 1                                       07760000
      i = RS.rs.AM.0                                                    07770000
                                                                        07780000
      RS.rs.AM.i.ACTION = AMACTION                                      07790000
      RS.rs.AM.i.APARM  = AMAPARM                                       07800000
      RS.rs.AM.i.TEXT   = AMTEXT                                        07810000
      RS.rs.AM.i.JOBNM  = AMJOBNM                                       07820000
      RS.rs.AM.i.SYSID  = AMSYSID                                       07830000
      RS.rs.AM.i.FLAG   = AMFLAG                                        07840000
                                                                        07850000
      Do a = 1 to RS.rs.AC.0                                            07860000
         If RS.rs.AC.a.ACTION = RS.rs.AM.i.ACTION,                      07870000
          & RS.rs.AC.a.APARM = RS.rs.AM.i.APARM then do                 07880000
            RS.rs.AC.a.AM.0 = RS.rs.AC.a.AM.0 + 1                       07890000
            j = RS.rs.AC.a.AM.0                                         07900000
            RS.rs.AC.a.AM.j = i                                         07910000
            Leave                                                       07920000
            End                                                         07930000
         End                                                            07940000
                                                                        07950000
   "ISPEXEC TBSKIP "TABAM                                               07960000
      End                                                               07970000
   "ISPEXEC TBEND "TABAM                                                07980000
                                                                        07990000
   Do i = 1 to RS.rs.AC.0                                               08000000
                                                                        08010000
      End                                                               08020000
                                                                        08030000
   "ISPEXEC TBOPEN "TABPR" NOWRITE"                                     08040000
   "ISPEXEC TBTOP "TABPR                                                08050000
   "ISPEXEC TBSKIP "TABPR                                               08060000
   If rc = 0 then do until rc > 0                                       08070000
      if symbol('RS.'prrname'.Index') = 'VAR',                          08080000
       & symbol('RS.'prpname'.Index') = 'VAR' then do                   08090000
         rs = RS.prrname.Index                                          08100000
         RS.rs.PR.0 = RS.rs.PR.0 + 1                                    08110000
         p = RS.rs.PR.0                                                 08120000
         RS.rs.PR.p = RS.prpname.Index                                  08130000
         RS.rs.PR.p.SUCC = PRSUCC                                       08140000
         RS.rs.PR.p.SMFID = PRSMFID                                     08141042
                                                                        08150000
         rs = RS.prpname.Index                                          08160000
         RS.rs.SU.0 = RS.rs.SU.0 + 1                                    08170000
         s = RS.rs.SU.0                                                 08180000
         RS.rs.SU.s = RS.prrname.Index                                  08190000
         End                                                            08200000
                                                                        08210000
      "ISPEXEC TBSKIP "TABPR                                            08220000
      End                                                               08230000
   "ISPEXEC TBEND "TABPR                                                08240000
                                                                        08250000
   "ISPEXEC TBOPEN "TABSC" NOWRITE"                                     08260000
   "ISPEXEC TBTOP "TABSC                                                08270000
   "ISPEXEC TBSKIP "TABSC                                               08280000
   If rc = 0 then do until rc > 0                                       08290000
      if symbol('RS.'scrname'.Index') = 'VAR' then do                   08300000
         rs = RS.scrname.Index                                          08310000
                                                                        08320000
         RS.rs.SC.0 = RS.rs.SC.0 + 1                                    08330000
         i = RS.rs.SC.0                                                 08340000
                                                                        08350000
         RS.rs.SC.i.DATEFR = SCDATEFR                                   08360000
         RS.rs.SC.i.DAYFR  = SCDAYFR                                    08370000
         RS.rs.SC.i.TIMEFR = SCTIMEFR                                   08380000
         RS.rs.SC.i.ACTFRM = SCACTFRM                                   08390000
         RS.rs.SC.i.ACTFRP = SCACTFRP                                   08400000
         RS.rs.SC.i.LATEFR = SCLATEFR                                   08410000
         RS.rs.SC.i.DATETO = SCDATETO                                   08420000
         RS.rs.SC.i.DAYTO  = SCDAYTO                                    08430000
         RS.rs.SC.i.TIMETO = SCTIMETO                                   08440000
         RS.rs.SC.i.ACTTO  = SCACTTO                                    08450000
         RS.rs.SC.i.ACTTOP = SCACTTOP                                   08460000
         RS.rs.SC.i.LATETO = SCLATETO                                   08470000
         RS.rs.SC.i.DAYTOR = SCDAYTOR                                   08480000
         RS.rs.SC.i.CALNAM = SCCALNAM                                   08490000
         End                                                            08500000
      "ISPEXEC TBSKIP "TABSC                                            08510000
      End                                                               08520000
   "ISPEXEC TBEND "TABSC                                                08530000
                                                                        08540000
   Return                                                               08550000
                                                                        08550109
                                                                        08550209
TOC: Procedure expose (Globals) TOC. H.                                 08551057
                                                                        08551109
   parse arg level, text                                                08551209
                                                                        08551309
   i = TOC.0 + 1                                                        08551409
   TOC.i.$Level = level                                                 08551509
   TOC.i.$Text = text                                                   08551609
   TOC.i.$Page = '?'                                                    08551718
   TOC.0 = i                                                            08552512
                                                                        08552709
   Return                                                               08552809
                                                                        08552909
                                                                        08553009
PrintTableOfContents: Procedure expose (Globals) TOC. H.                08553157
                                                                        08553209
   H.NEWREPORT = 1                                                      08553309
   H.0 = 5                                                              08554009
   H.1 = '1'                                                            08555009
   H.1 = overlay('Contents', H.1, 2)                                    08556009
   H.2 = '-'                                                            08558009
   H.3 = ' '                                                            08559109
   H.4 = ' 'copies('_',131)                                             08559709
   H.5 = '0'                                                            08559809
                                                                        08559909
   Do i = 1 to TOC.0                                                    08560609
      if TOC.i.$Level = 1 Then T = '-'copies('.  ',42)                  08560715
                          Else T = ' 'copies('.  ',42)                  08560815
      T = overlay(left(' ',3+5*TOC.i.$Level) TOC.i.$Text, T, 2)         08560916
      T = overlay(right(TOC.i.$Page,3), T, 128)                         08561015
      call Put T                                                        08561114
      end                                                               08561209
                                                                        08561309
   Return                                                               08561409
                                                                        08562000
                                                                        08570000
Put: Procedure expose (Globals) LID H. TOC.                             08580057
                                                                        08590000
   parse arg Text, Flag                                                 08600000
                                                                        08610000
   If arg() = 1 Then Flag = 0                                           08620000
                Else Flag = 1                                           08630000
                                                                        08640000
   ASA = left(Text,1)                                                   08650000
   Select                                                               08660000
      When ASA = ' ' Then l = 1                                         08670000
      When ASA = '0' Then l = 2                                         08680000
      When ASA = '-' Then l = 3                                         08690000
      When ASA = '+' Then l = 0                                         08700000
      When ASA = '1' Then l = 1                                         08710000
      Otherwise                                                         08720000
      l = 1                                                             08730000
      Text = ' 'TEXT                                                    08740000
      End                                                               08750000
                                                                        08760000
   If Flag = 0 Then Do                                                  08770000
      If H.NEWREPORT = 1,                                               08780000
       ! ASA = '1',                                                     08790000
       ! H.LINE+l > H.LINES Then Do                                     08800000
         Text = overlay(' ', Text, 1)                                   08810000
         Call PrintTrailer                                              08820000
         Call PrintHeader                                               08830000
         H.NEWREPORT = 0                                                08840001
         End                                                            08850000
      Else H.LINE = H.LINE + l                                          08850127
                                                                        08850226
      Do i = TOC.$L To TOC.0                                            08851026
         If TOC.i.$Page = '?' Then TOC.i.$Page = H.PAGE                 08852026
         End                                                            08853026
      TOC.$L = TOC.0                                                    08854026
      End                                                               08870000
                                                                        08880000
   LINE1 = left(Text,132)                                               08890000
   "EXECIO 1 DISKW SYSPRINT (STEM LINE"                                 08970031
   Return                                                               08990000
                                                                        09000000
                                                                        09010000
PrintHeader: Procedure expose (Globals) LID H. TOC.                     09020057
                                                                        09030000
   H.PAGE = H.PAGE + 1                                                  09040025
   H.LINE = 1                                                           09050025
                                                                        09060025
   If H.NEWREPORT = 1 Then Do                                           09070001
      If H.PAGE//2 = 0 Then Do                                          09080001
         H.PAGE = H.PAGE + 1                                            09090001
         call Put '1 ', "Header"                                        09100001
         End                                                            09101004
      End                                                               09110001
   Do i = 1 to H.0                                                      09120000
      call Put H.i, "Header"                                            09130000
      end                                                               09140000
                                                                        09150000
   Return                                                               09160000
                                                                        09170000
                                                                        09180000
PrintTrailer: Procedure expose (Globals) LID H. TOC..                   09190057
                                                                        09200000
   If H.PAGE = 0 ! H.LINE = 0 Then Return                               09210024
                                                                        09220000
   T.0 = 5                                                              09230057
   T.1 = '0'copies('_',131)                                             09240000
   T.2 = ' '                                                            09250000
   T.2 = overlay('designed by Christian Kulovits', T.2, 3)              09260000
   T.2 = overlay('Page:'right(H.PAGE,5), T.2, 122)                      09270000
   T.3 = ' '                                                            09280000
   T.3 = overlay('Austrian Airlines ITSOC', T.3, 15)                    09290057
   T.4 = ' '                                                            09300000
   T.4 = overlay('ITSOC - IT System Engineering and Production', T.4,15)09310057
   T.5 = '-'                                                            09311057
   T.5 = overlay('System Automation, Managed Resources for',            09312057
                 'Profile' Profile, T.5,15)                             09313057
                                                                        09320000
   If H.LINE < H.LINES Then Do                                          09330000
      ASA = '-'                                                         09340000
      Do trunc((H.LINES - H.LINE)/3)                                    09350000
         Call Put ASA' ', "Trailer"                                     09360000
         End                                                            09370000
                                                                        09380000
      ASA = ' '                                                         09390000
      Do (H.LINES - H.LINE)//3                                          09400000
         Call Put ASA' ', "Trailer"                                     09410000
         End                                                            09420000
      End                                                               09430000
                                                                        09440000
   Do i = 1 to T.0                                                      09450000
      call Put T.i, "Trailer"                                           09460000
      end                                                               09470000
                                                                        09480000
   H.LINE = 0                                                           09490000
   Return                                                               09500000
