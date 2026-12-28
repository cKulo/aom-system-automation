/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.100  2009.01.08   13:32:00.303319 */            00040099
/*                                                                      00050000
<help>                                                                  00051099
                                                                        00052099
   Use this REXX EXEC to define variables in the REXX Shared            00060000
   Variable Pool. A shared variable's value is available to all EXECs   00070000
   running under AF/Operator and is preserved after the EXEC            00080000
   that created it terminates.                                          00090000
                                                                        00100000
   Activities:    START                                                 00110024
                  VPUT                                                  00120003
                  VGET                                                  00130003
                  VDEL                                                  00140003
                  VLIST                                                 00150014
                  TRACE                                                 00160014
                                                                        00162099
     mfg Kulovits/ITSOC                                                 00162199
</help>                                                                 00163099
*/                                                                      00170012
                                                                        00180012
/*%INCLUDE AO$EXC */                                                    00190012
/*%INCLUDE AO$TRACE */                                                  00200012
/*%INCLUDE AO$ARG */                                                    00210012
                                                                        00220012
parse upper var arg arg1 arg2 .                                         00230012
                                                                        00240012
if arg2 = '.' then arg2 = ''                                            00250012
activity = space(arg1 arg2)                                             00260012
                                                                        00270012
call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00280019
call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00290012
                                                                        00302099
select                                                                  00310012
   /*%INCLUDE AO$HELP */                                                00310199
   when activity = 'START' then do                                      00320024
                                                                        00330012
      rc = SHARVGET("SYSTEM","SYS.")                                    00331099
                                                                        00332099
      AOM.System.AOSYSID.Status = "?"                                   00340021
      AOM.VTAM.AOSYSID.Status = "?"                                     00350037
                                                                        00360022
      AOM.Wto.Rout = "1"              /*                         */     00370022
      AOM.Wto.Desc = "4"              /*                         */     00380022
      AOM.Wto.MsgPrefix = "!AOM"      /*                         */     00390022
      AOM.Notify.User = "B48835A "    /*                         */     00400022
                                                                        00410022
                                                                        00420055
      AOM.XCF.0 = 5                                                     00430055
      AOM.XCF.1.SID   = 'SY1'                                           00440055
      AOM.XCF.1.Group = 'KOGSY1'                                        00450055
      AOM.XCF.2.SID   = 'SY2'                                           00460055
      AOM.XCF.2.Group = 'KOGSY2'                                        00470055
      AOM.XCF.3.SID   = 'SY3'                                           00480055
      AOM.XCF.3.Group = 'KOGSY3'                                        00490055
      AOM.XCF.4.SID   = 'SY4'                                           00500055
      AOM.XCF.4.Group = 'KOGSY4'                                        00510055
      AOM.XCF.5.SID   = 'SY5'                                           00520055
      AOM.XCF.5.Group = 'KOGSY5'                                        00530055
                                                                        00540055
                                                                        00550099
      AOM.RACF.Userid   = "AOM"                                         00560099
      AOM.RACF.Password = "AOM"                                         00570099
                                                                        00580028
      e = 'E5'                                                          00590099
      AOM.CICS.e.JobType = 'STC'                                        00600099
      AOM.CICS.e.UserId  = 'ECICS5'                                     00610099
      AOM.CICS.e.JobName = 'ECICS5'                                     00620099
      AOM.CICS.e.ApplId  = 'CICSE5'                                     00630099
                                                                        00640099
      e = 'E9'                                                          00650099
      AOM.CICS.e.JobType = 'STC'                                        00660099
      AOM.CICS.e.UserId  = 'ECICS9'                                     00670099
      AOM.CICS.e.JobName = 'ECICS9'                                     00680099
      AOM.CICS.e.ApplId  = 'CICSE9'                                     00690099
                                                                        00700099
      e = 'T1'                                                          00710099
      AOM.CICS.e.JobType = 'STC'                                        00720099
      AOM.CICS.e.UserId  = 'TCICS1'                                     00730099
      AOM.CICS.e.JobName = 'TCICS1'                                     00740099
      AOM.CICS.e.ApplId  = 'CICST1'                                     00750099
                                                                        00760099
      e = 'T2'                                                          00770099
      AOM.CICS.e.JobType = 'STC'                                        00780099
      AOM.CICS.e.UserId  = 'TCICS2'                                     00790099
      AOM.CICS.e.JobName = 'TCICS2'                                     00800099
      AOM.CICS.e.ApplId  = 'CICST2'                                     00810099
                                                                        00820099
      e = 'T3'                                                          00830099
      AOM.CICS.e.JobType = 'STC'                                        00840099
      AOM.CICS.e.UserId  = 'TCICS3'                                     00850099
      AOM.CICS.e.JobName = 'TCICS3'                                     00860099
      AOM.CICS.e.ApplId  = 'CICST3'                                     00870099
                                                                        00880099
      e = 'T4'                                                          00890099
      AOM.CICS.e.JobType = 'STC'                                        00900099
      AOM.CICS.e.UserId  = 'TCICS4'                                     00910099
      AOM.CICS.e.JobName = 'TCICS4'                                     00920099
      AOM.CICS.e.ApplId  = 'CICST4'                                     00930099
                                                                        00940099
      e = 'T5'                                                          00950099
      AOM.CICS.e.JobType = 'STC'                                        00960099
      AOM.CICS.e.UserId  = 'TCICS5'                                     00970099
      AOM.CICS.e.JobName = 'TCICS5'                                     00980099
      AOM.CICS.e.ApplId  = 'CICST5'                                     00990099
                                                                        01000099
      e = 'T9'                                                          01010099
      AOM.CICS.e.JobType = 'STC'                                        01020099
      AOM.CICS.e.UserId  = 'TCICS9'                                     01030099
      AOM.CICS.e.JobName = 'TCICS9'                                     01040099
      AOM.CICS.e.ApplId  = 'CICST9'                                     01050099
                                                                        01060099
      e = 'T10'                                                         01070099
      AOM.CICS.e.JobType = 'STC'                                        01080099
      AOM.CICS.e.UserId  = 'TCICS10'                                    01090099
      AOM.CICS.e.JobName = 'TCICS10'                                    01100099
      AOM.CICS.e.ApplId  = 'CICST10'                                    01110099
                                                                        01120099
      e = 'T11'                                                         01130099
      AOM.CICS.e.JobType = 'STC'                                        01140099
      AOM.CICS.e.UserId  = 'TCICS11'                                    01150099
      AOM.CICS.e.JobName = 'TCICS11'                                    01160099
      AOM.CICS.e.ApplId  = 'CICST11'                                    01170099
                                                                        01180099
      e = 'P1'                                                          01190099
      AOM.CICS.e.JobType = 'STC'                                        01200099
      AOM.CICS.e.UserId  = 'PCICS1'                                     01210099
      AOM.CICS.e.JobName = 'PCICS1'                                     01220099
      AOM.CICS.e.ApplId  = 'CICSP1'                                     01230099
                                                                        01240099
      e = 'P2'                                                          01250099
      AOM.CICS.e.JobType = 'STC'                                        01260099
      AOM.CICS.e.UserId  = 'PCICS2'                                     01270099
      AOM.CICS.e.JobName = 'PCICS2'                                     01280099
      AOM.CICS.e.ApplId  = 'CICSP2'                                     01290099
                                                                        01300099
      e = 'P3'                                                          01310099
      AOM.CICS.e.JobType = 'STC'                                        01320099
      AOM.CICS.e.UserId  = 'PCICS3'                                     01330099
      AOM.CICS.e.JobName = 'PCICS3'                                     01340099
      AOM.CICS.e.ApplId  = 'CICSP3'                                     01350099
                                                                        01360099
      e = 'P4'                                                          01370099
      AOM.CICS.e.JobType = 'STC'                                        01380099
      AOM.CICS.e.UserId  = 'PCICS4'                                     01390099
      AOM.CICS.e.JobName = 'PCICS4'                                     01400099
      AOM.CICS.e.ApplId  = 'CICSP4'                                     01410099
                                                                        01420099
      e = 'P5'                                                          01430099
      AOM.CICS.e.JobType = 'STC'                                        01440099
      AOM.CICS.e.UserId  = 'PCICS5'                                     01450099
      AOM.CICS.e.JobName = 'PCICS5'                                     01460099
      AOM.CICS.e.ApplId  = 'CICSP5'                                     01470099
                                                                        01480099
      e = 'P9'                                                          01490099
      AOM.CICS.e.JobType = 'STC'                                        01500099
      AOM.CICS.e.UserId  = 'PCICS9'                                     01510099
      AOM.CICS.e.JobName = 'PCICS9'                                     01520099
      AOM.CICS.e.ApplId  = 'CICSP9'                                     01530099
                                                                        01540099
      e = 'P10'                                                         01550099
      AOM.CICS.e.JobType = 'STC'                                        01560099
      AOM.CICS.e.UserId  = 'PCICS10'                                    01570099
      AOM.CICS.e.JobName = 'PCICS10'                                    01580099
      AOM.CICS.e.ApplId  = 'CICSP10'                                    01590099
                                                                        01600099
      e = 'P11'                                                         01610099
      AOM.CICS.e.JobType = 'STC'                                        01620099
      AOM.CICS.e.UserId  = 'PCICS11'                                    01630099
      AOM.CICS.e.JobName = 'PCICS11'                                    01640099
      AOM.CICS.e.ApplId  = 'CICSP11'                                    01650099
                                                                        01660099
      appltype = "AFGATE"                                               01670099
      AOM.ENV.appltype.Applid        = "OVIAO"                          01680099
      AOM.ENV.appltype.Applid        = "OVI"SYS.S"AO"                   01681099
      AOM.ENV.appltype.DLM           = d2c(255)                         01690099
      AOM.ENV.appltype.Trace         = ""                               01700099
      AOM.ENV.appltype.DiagnoseLevel = 100                              01710099
      AOM.ENV.appltype.ReturnOnError = 0                                01720099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01730099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01740099
                                                                        01750099
      appltype = "OMCICS"                                               01760099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01770099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01780099
                                                                        01790099
      appltype = "OMDB2"                                                01800099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01810099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01820099
                                                                        01830099
      appltype = "OMIMS"                                                01840099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01850099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01860099
                                                                        01870099
      appltype = "OMMVS"                                                01880099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01890099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01900099
                                                                        01910099
      appltype = "OMVIEW"                                               01920099
      AOM.ENV.appltype.Userid        = AOM.RACF.Userid                  01930099
      AOM.ENV.appltype.Password      = AOM.RACF.Password                01940099
                                                                        01950099
                                                                        01960099
      applname = 'TSO'                                                  01970099
      AOM.ENV.applname.Applid        = "TSO"                            01980099
/*    AOM.ENV.applname.Userid        = AOM.RACF.Userid     */           01990099
/*    AOM.ENV.applname.Password      = AOM.RACF.Password   */           02000099
/*    AOM.ENV.applname.DiagnoseLevel = 699                 */           02010099
      AOM.ENV.applname.Type          = "AFGATE"                         02020099
      AOM.ENV.applname.LogonScript   = "TSO"                            02030099
                                                                        02040099
      applname = 'CADS'                                                 02050099
      AOM.ENV.applname.Applid        = "CADS"                           02060099
      AOM.ENV.applname.Type          = "AFGATE"                         02070099
      AOM.ENV.applname.LogonScript   = "CADS"                           02080099
                                                                        02090099
      applname = 'CADSI1'                                               02091099
      AOM.ENV.applname.Applid        = "CADSI1"                         02092099
      AOM.ENV.applname.Type          = "AFGATE"                         02093099
      AOM.ENV.applname.LogonScript   = "CADS"                           02094099
                                                                        02095099
      applname = 'CADSI2'                                               02096099
      AOM.ENV.applname.Applid        = "CADSI2"                         02097099
      AOM.ENV.applname.Type          = "AFGATE"                         02098099
      AOM.ENV.applname.LogonScript   = "CADS"                           02099099
                                                                        02099199
      applname = 'CA7'                                                  02100099
      AOM.ENV.applname.Applid        = "CA7"                            02110099
      AOM.ENV.applname.Type          = "AFGATE"                         02120099
      AOM.ENV.applname.LogonScript   = "CA7"                            02130099
                                                                        02140099
      applname = 'CA71'                                                 02150099
      AOM.ENV.applname.Applid        = "CA71"                           02160099
      AOM.ENV.applname.Type          = "AFGATE"                         02170099
      AOM.ENV.applname.LogonScript   = "CA7"                            02180099
                                                                        02190099
      applname = 'CA72'                                                 02200099
      AOM.ENV.applname.Applid        = "CA72"                           02210099
      AOM.ENV.applname.Type          = "AFGATE"                         02220099
      AOM.ENV.applname.LogonScript   = "CA7"                            02230099
                                                                        02240099
      applname = 'T1'                                                   02250099
      AOM.ENV.applname.Applid        = "CICS"applname                   02260099
      AOM.ENV.applname.Type          = "AFGATE"                         02270099
      AOM.ENV.applname.LogonScript   = "CICS"                           02280099
                                                                        02290099
      applname = 'T2'                                                   02300099
      AOM.ENV.applname.Applid        = "CICS"applname                   02310099
      AOM.ENV.applname.Type          = "AFGATE"                         02320099
      AOM.ENV.applname.LogonScript   = "CICS"                           02330099
                                                                        02340099
      applname = 'T3'                                                   02350099
      AOM.ENV.applname.Applid        = "CICS"applname                   02360099
      AOM.ENV.applname.Type          = "AFGATE"                         02370099
      AOM.ENV.applname.LogonScript   = "CICS"                           02380099
                                                                        02390099
      applname = 'T4'                                                   02400099
      AOM.ENV.applname.Applid        = "CICS"applname                   02410099
      AOM.ENV.applname.Type          = "AFGATE"                         02420099
      AOM.ENV.applname.LogonScript   = "CICS"                           02430099
                                                                        02440099
      applname = 'T5'                                                   02450099
      AOM.ENV.applname.Applid        = "CICS"applname                   02460099
      AOM.ENV.applname.Type          = "AFGATE"                         02470099
      AOM.ENV.applname.LogonScript   = "CICS"                           02480099
                                                                        02490099
      applname = 'T9'                                                   02500099
      AOM.ENV.applname.Applid        = "CICS"applname                   02510099
      AOM.ENV.applname.Type          = "AFGATE"                         02520099
      AOM.ENV.applname.LogonScript   = "CICS"                           02530099
                                                                        02540099
      applname = 'T10'                                                  02550099
      AOM.ENV.applname.Applid        = "CICS"applname                   02560099
      AOM.ENV.applname.Type          = "AFGATE"                         02570099
      AOM.ENV.applname.LogonScript   = "CICS"                           02580099
                                                                        02590099
      applname = 'E5'                                                   02600099
      AOM.ENV.applname.Applid        = "CICS"applname                   02610099
      AOM.ENV.applname.Type          = "AFGATE"                         02620099
      AOM.ENV.applname.LogonScript   = "CICS"                           02630099
                                                                        02640099
      applname = 'E9'                                                   02650099
      AOM.ENV.applname.Applid        = "CICS"applname                   02660099
      AOM.ENV.applname.Type          = "AFGATE"                         02670099
      AOM.ENV.applname.LogonScript   = "CICS"                           02680099
                                                                        02690099
      applname = 'P1'                                                   02700099
      AOM.ENV.applname.Applid        = "CICS"applname                   02710099
      AOM.ENV.applname.Type          = "AFGATE"                         02720099
      AOM.ENV.applname.LogonScript   = "CICS"                           02730099
                                                                        02740099
      applname = 'P2'                                                   02750099
      AOM.ENV.applname.Applid        = "CICS"applname                   02760099
      AOM.ENV.applname.Type          = "AFGATE"                         02770099
      AOM.ENV.applname.LogonScript   = "CICS"                           02780099
                                                                        02790099
      applname = 'P3'                                                   02800099
      AOM.ENV.applname.Applid        = "CICS"applname                   02810099
      AOM.ENV.applname.Type          = "AFGATE"                         02820099
      AOM.ENV.applname.LogonScript   = "CICS"                           02830099
                                                                        02840099
      applname = 'P5'                                                   02850099
      AOM.ENV.applname.Applid        = "CICS"applname                   02860099
      AOM.ENV.applname.Type          = "AFGATE"                         02870099
      AOM.ENV.applname.LogonScript   = "CICS"                           02880099
                                                                        02890099
      applname = 'P9'                                                   02900099
      AOM.ENV.applname.Applid        = "CICS"applname                   02910099
      AOM.ENV.applname.Type          = "AFGATE"                         02920099
      AOM.ENV.applname.LogonScript   = "CICS"                           02930099
                                                                        02940099
      applname = 'P10'                                                  02950099
      AOM.ENV.applname.Applid        = "CICS"applname                   02960099
      AOM.ENV.applname.Type          = "AFGATE"                         02970099
      AOM.ENV.applname.LogonScript   = "CICS"                           02980099
                                                                        02990099
      applname = 'SY1'                                                  03000099
      AOM.ENV.applname.Applid        = "OMARCOL"                        03010099
      AOM.ENV.applname.Type          = "OMMVS"                          03020099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03030099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03040099
      AOM.ENV.applname.UserData      = ""                               03050099
      AOM.ENV.applname.Interval      = "00:05:00"                       03060099
      AOM.ENV.applname.Status        = "N/A"                            03070099
                                                                        03080035
      applname = 'SY2'                                                  03090099
      AOM.ENV.applname.Applid        = "OMBRCOL"                        03100099
      AOM.ENV.applname.Type          = "OMMVS"                          03110099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03120099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03130099
      AOM.ENV.applname.UserData      = ""                               03140099
      AOM.ENV.applname.Interval      = "00:05:00"                       03150099
      AOM.ENV.applname.Status        = "N/A"                            03160099
                                                                        03170035
      applname = 'SY3'                                                  03180099
      AOM.ENV.applname.Applid        = "OMCRCOL"                        03190099
      AOM.ENV.applname.Type          = "OMMVS"                          03200099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03210099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03220099
      AOM.ENV.applname.UserData      = ""                               03230099
      AOM.ENV.applname.Interval      = "00:05:00"                       03240099
      AOM.ENV.applname.Status        = "N/A"                            03250099
                                                                        03260035
      applname = 'SY4'                                                  03270099
      AOM.ENV.applname.Applid        = "OMDRCOL"                        03280099
      AOM.ENV.applname.Type          = "OMMVS"                          03290099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03300099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03310099
      AOM.ENV.applname.UserData      = ""                               03320099
      AOM.ENV.applname.Interval      = "00:05:00"                       03330099
      AOM.ENV.applname.Status        = "N/A"                            03340099
                                                                        03350035
      applname = 'SY5'                                                  03360099
      AOM.ENV.applname.Applid        = "OMERCOL"                        03370099
      AOM.ENV.applname.Type          = "OMMVS"                          03380099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03390099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03400099
      AOM.ENV.applname.UserData      = ""                               03410099
      AOM.ENV.applname.Interval      = "00:05:00"                       03420099
      AOM.ENV.applname.Status        = "N/A"                            03430099
                                                                        03440038
/*    applname = 'TCICS1'                                               03450099
      AOM.ENV.applname.Applid        = "OCBCI"                          03460099
      AOM.ENV.applname.Type          = "OMCICS"                         03470099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03480099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03490099
      AOM.ENV.applname.UserData      = "CICS=TCICS1"                    03500099
      AOM.ENV.applname.Interval      = "00:01:00"                       03510099
      AOM.ENV.applname.Status        = "N/A"                            03520099
                                                                        03530035
      applname = 'TCICS2'                                               03540099
      AOM.ENV.applname.Applid        = "OCBCI"                          03550099
      AOM.ENV.applname.Type          = "OMCICS"                         03560099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03570099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03580099
      AOM.ENV.applname.UserData      = "CICS=TCICS2"                    03590099
      AOM.ENV.applname.Interval      = "00:01:00"                       03600099
      AOM.ENV.applname.Status        = "N/A"                            03610099
                                                                        03620035
      applname = 'TCICS3'                                               03630099
      AOM.ENV.applname.Applid        = "OCBCI"                          03640099
      AOM.ENV.applname.Type          = "OMCICS"                         03650099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03660099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03670099
      AOM.ENV.applname.UserData      = "CICS=TCICS3"                    03680099
      AOM.ENV.applname.Interval      = "00:01:00"                       03690099
      AOM.ENV.applname.Status        = "N/A"                            03700099
*/                                                                      03710099
      applname = 'TCICS4'                                               03720099
      AOM.ENV.applname.Applid        = "OCBCI"                          03730099
      AOM.ENV.applname.Type          = "OMCICS"                         03740099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03750099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03760099
      AOM.ENV.applname.UserData      = "CICS=TCICS4,USER=T4"            03770099
      AOM.ENV.applname.Interval      = "00:01:00"                       03780099
      AOM.ENV.applname.Status        = "N/A"                            03790099
/*                                                                      03800099
      applname = 'TCICS5'                                               03810099
      AOM.ENV.applname.Applid        = "OCBCI"                          03820099
      AOM.ENV.applname.Type          = "OMCICS"                         03830099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03840099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03850099
      AOM.ENV.applname.UserData      = "CICS=TCICS5"                    03860099
      AOM.ENV.applname.Interval      = "00:01:00"                       03870099
      AOM.ENV.applname.Status        = "N/A"                            03880099
                                                                        03890099
      applname = 'TCICS9'                                               03900099
      AOM.ENV.applname.Applid        = "OCBCI"                          03910099
      AOM.ENV.applname.Type          = "OMCICS"                         03920099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  03930099
      AOM.ENV.applname.Password      = AOM.RACF.Password                03940099
      AOM.ENV.applname.UserData      = "CICS=TCICS9"                    03950099
      AOM.ENV.applname.Interval      = "00:01:00"                       03960099
      AOM.ENV.applname.Status        = "N/A"                            03970099
*/                                                                      03980099
      applname = 'PCICS5'                                               03990099
      AOM.ENV.applname.Applid        = "OCBCI"                          04000099
      AOM.ENV.applname.Type          = "OMCICS"                         04010099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  04020099
      AOM.ENV.applname.Password      = AOM.RACF.Password                04030099
      AOM.ENV.applname.UserData      = "CICS=PCICS5,USER=P5"            04040099
      AOM.ENV.applname.Interval      = "00:01:00"                       04050099
      AOM.ENV.applname.Status        = "N/A"                            04060099
                                                                        04070099
      applname = 'PCICS9'                                               04080099
      AOM.ENV.applname.Applid        = "OCBCI"                          04090099
      AOM.ENV.applname.Type          = "OMCICS"                         04100099
      AOM.ENV.applname.Userid        = AOM.RACF.Userid                  04110099
      AOM.ENV.applname.Password      = AOM.RACF.Password                04120099
      AOM.ENV.applname.UserData      = "CICS=PCICS9,USER=P9"            04130099
      AOM.ENV.applname.Interval      = "00:01:00"                       04140099
      AOM.ENV.applname.Status        = "N/A"                            04150099
                                                                        04160099
                                                                        04170099
      AOM.Prod.User.List = "CA7 "                                       04180099
                                                                        04190035
      AOM.SNPP.IPAddress      = "v0057226.vie.aua.com"                  04200098
      AOM.SNPP.Port           = "444"                                   04210098
      AOM.SNPP.Trace          = "Y"                                     04220081
                                                                        04230041
                                                                        04240035
/*    AOM.SMTP.IPAddress      = "smtp-relay.vie.aua.com"        */      04250099
/*    AOM.SMTP.IPAddress      = "sysa.vie.aua.com"*/                    04260081
/*    AOM.SMTP.Port           = "25"                            */      04270099
/*    AOM.SMTP.Trace          = "N"                             */      04280099
                                                                        04290081
                                                                        04300081
      AOM.SMTP.IPAddress      = "smtp-relay.gate01.skylines.global"     04310099
/*    AOM.SMTP.IPAddress      = "10.201.62.4"   */                      04320099
      AOM.SMTP.Port           = "25"                                    04330099
      AOM.SMTP.Status         = "enabled"   /* enabled/disabled */      04340099
      AOM.SMTP.Trace          = "Y"                                     04350099
                                                                        04360099
                                                                        04370099
      AOM.Exec.GlobalExec.TraceOpt = "O"  /* Set global Trace Option */ 04380035
/*    AOM.Exec.SAMPLE.TraceOpt = "O" *//* Set Trace option for SAMPLE*/ 04390035
                                                                        04400035
                                                                        04410035
      rc = SHARVPUT("SYSTEM","AOM.")                                    04420035
                                                                        04430035
      "TRAP DEL("Src.TrapId"*)"                                         04440099
                                                                        04450083
      "TRAP ADD("Src.TrapId"PUT)",                                      04460099
       "CMD('"AOSUBSYS" VPUT *CMD')",                                   04470035
       "ACTION('EX "Src.Exec" ''VPUT''')",                              04480099
       "AOTRAP",                                                        04490035
       "LOG",                                                           04500035
       "ENABLE"                                                         04510035
                                                                        04520083
      "TRAP ADD("Src.TrapId"PUTX)",                                     04530099
       "CMD('"AOSUBSYS" VPUTX *CMD')",                                  04540083
       "ACTION('EX "Src.Exec" ''VPUTX''')",                             04550099
       "AOTRAP",                                                        04560083
       "LOG",                                                           04570083
       "ENABLE"                                                         04580083
                                                                        04590083
      "TRAP ADD("Src.TrapId"GET)",                                      04600099
       "CMD('"AOSUBSYS" VGET *CMD')",                                   04610035
       "ACTION('EX "Src.Exec" ''VGET''')",                              04620099
       "AOTRAP",                                                        04630035
       "LOG",                                                           04640035
       "ENABLE"                                                         04650035
                                                                        04660083
      "TRAP ADD("Src.TrapId"GETX)",                                     04670099
       "CMD('"AOSUBSYS" VGETX *CMD')",                                  04680083
       "ACTION('EX "Src.Exec" ''VGETX''')",                             04690099
       "AOTRAP",                                                        04700083
       "LOG",                                                           04710083
       "ENABLE"                                                         04720083
                                                                        04730083
      "TRAP ADD("Src.TrapId"DEL)",                                      04740099
       "CMD('"AOSUBSYS" VDEL *CMD')",                                   04750035
       "ACTION('EX "Src.Exec" ''VDEL''')",                              04760099
       "AOTRAP",                                                        04770035
       "LOG",                                                           04780035
       "ENABLE"                                                         04790035
                                                                        04800083
      "TRAP ADD("Src.TrapId"DELX)",                                     04810099
       "CMD('"AOSUBSYS" VDELX *CMD')",                                  04820083
       "ACTION('EX "Src.Exec" ''VDELX''')",                             04830099
       "AOTRAP",                                                        04840083
       "LOG",                                                           04850083
       "ENABLE"                                                         04860083
                                                                        04870083
      "TRAP ADD("Src.TrapId"LIST)",                                     04880099
       "CMD('"AOSUBSYS" VLIST *CMD')",                                  04890035
       "ACTION('EX "Src.Exec" ''VLIST''')",                             04900099
       "AOTRAP",                                                        04910035
       "LOG",                                                           04920035
       "ENABLE"                                                         04930035
                                                                        04940083
      "TRAP ADD("Src.TrapId"TRACE)",                                    04950099
       "CMD('"AOSUBSYS" TRACE *CMD')",                                  04960035
       "ACTION('EX "Src.Exec" ''TRACE''')",                             04970099
       "AOTRAP",                                                        04980035
       "LOG",                                                           04990035
       "ENABLE"                                                         05000035
      end                                                               05010035
                                                                        05020035
   when activity = 'VPUT' then do                                       05030035
      parse var aotext . "VPUT " variable value                         05040035
      rc = value(variable,value)                                        05050035
      rc = SHARVPUT("SYSTEM",variable)                                  05060035
      Queue "VPUT completed with rc "rc                                 05070099
      Queue " "variable": >"value(variable)"<"                          05080099
      end                                                               05090035
                                                                        05100035
   when activity = 'VPUTX' then do                                      05110083
      parse var aotext . "VPUTX " variable value                        05120083
      rc = value(variable,value)                                        05130083
      rc = SHARVPUT("SYSPLEX",variable)                                 05140083
      Queue "VPUTX completed with rc "rc                                05150099
      Queue " "variable": >"value(variable)"<"                          05160099
      end                                                               05170083
                                                                        05180083
   when activity = 'VGET' then do                                       05190035
      parse upper var aotext . "VGET " variable .                       05200035
      rc = SHARVGET("SYSTEM",variable)                                  05210035
      Queue "VGET completed with rc "rc                                 05220099
      Queue " "variable": >"value(variable)"<"                          05230099
      end                                                               05240035
                                                                        05250035
   when activity = 'VGETX' then do                                      05260083
      parse upper var aotext . "VGETX " variable .                      05270083
      rc = SHARVGET("SYSPLEX",variable)                                 05280083
      Queue "VGETX completed with rc "rc                                05290099
      Queue " "variable": >"value(variable)"<"                          05300099
      end                                                               05310083
                                                                        05320083
   when activity = 'VDEL' then do                                       05330035
      parse upper var aotext . "VDEL " variable .                       05340035
      rc = SHARVDEL("SYSTEM",variable)                                  05350035
      Queue "VDEL completed with rc "rc                                 05360099
      end                                                               05370035
                                                                        05380035
   when activity = 'VDELX' then do                                      05390083
      parse upper var aotext . "VDELX " variable .                      05400083
      rc = SHARVDEL("SYSPLEX",variable)                                 05410083
      Queue "VDELX completed with rc "rc                                05420099
      end                                                               05430083
                                                                        05440083
   when activity = 'VLIST' then do                                      05450035
      parse upper var aotext . "VLIST " variable operands               05460035
/*    "SHOW RSVS ("variable")" operands */                              05470085
      rc = AFSHOW("SHOW RSVS ("variable")" operands)                    05480085
      if rc = 0 then do                                                 05490085
         do i = 1 to AFSHOW.0                                           05500085
            parse var AFSHOW.i 'š' msgid . '=' data                     05510085
            select                                                      05520085
               when msgid = 'AOP0767' then do                           05530085
                  line = '  'data                                       05540085
                  if pos('NODATA',operands) > 0 then Queue line         05550099
                  end                                                   05560085
               when msgid = 'AOP0768' then do                           05570085
                  if length(line) > 32 then line = left(line,32)'+'     05580085
                  line = overlay(data, line, 36)                        05590085
                  Queue line                                            05600099
                  end                                                   05610085
               otherwise                                                05620085
               Queue AFSHOW.i                                           05630099
               end                                                      05640085
            end                                                         05650085
         end                                                            05660085
      Queue "VLIST completed with rc "rc                                05670099
      end                                                               05680035
                                                                        05690035
   when activity = 'TRACE' then do                                      05700035
      parse upper var aotext . "TRACE " name action .                   05710035
      select                                                            05720048
         when action = 'A' then nop                                     05730048
         when action = 'C' then nop                                     05740048
         when action = 'E' then nop                                     05750099
         when action = 'F' then nop                                     05760048
         when action = 'I' then nop                                     05770048
         when action = 'L' then nop                                     05780048
         when action = 'N' then nop                                     05790048
         when action = 'O' then nop                                     05800048
         when action = 'R' then nop                                     05810048
         when action = 'S' then nop                                     05820048
         otherwise                                                      05830048
         action = 'I'                                                   05840048
         end                                                            05850048
      AOM.Exec.name.TraceOpt = action                                   05860035
      rc = SHARVPUT("SYSTEM","AOM.Exec."name".TraceOpt")                05870086
      Queue "AOM.Exec."name".TraceOpt set to "action ", rc="rc          05880099
      end                                                               05890035
                                                                        05900035
   otherwise                                                            05910035
   /*%INCLUDE AO$EVENT */                                               05911099
   end                                                                  05930035
                                                                        05930199
If Src.Mode = 'COMMAND' Then Do                                         05931099
/*%INCLUDE AO$INFO */                                                   05932099
   End                                                                  05933099
                                                                        05940035
return                                                                  05950035
                                                                        05960035
/*%INCLUDE AO$ERROR */                                                  05970035
                                                                        05980009
