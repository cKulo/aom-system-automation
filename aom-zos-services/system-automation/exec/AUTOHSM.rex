/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 2003.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.05  2005.09.13   14:38:50.639795 */             00031005
/*                                                                      00032001
<help>                                                                  00033001
                                                                        00034001
   Provides automation options for DFHSM.                               00035001
                                                                        00036001
   Available activities                                                 00080001
      START                                                             00090001
      STOP                                                              00160001
                                                                        00170001
</help>                                                                 00180001
*/                                                                      00190001
                                                                        00200001
/*%INCLUDE AO$EXC */                                                    00210001
/*%INCLUDE AO$TRACE */                                                  00220001
/*%INCLUDE AO$ARG */                                                    00230001
                                                                        00240001
Parse Upper Var Arg arg1 arg2 .                                         00250001
                                                                        00260001
If arg2 = '.' Then arg2 = ''                                            00270001
activity = space(arg1 arg2)                                             00280001
                                                                        00290001
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOTRAP',,                   00300004
             'AOJNAME', 'AOASID'                                        00310004
                                                                        00320001
                                                                        00330001
If AOTTYPE = 'WTO' Then Do                                              00450001
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00451001
   enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 30)      00452001
                                                                        00453001
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00455001
                         Else Parse Var AOTEXT msgid .                  00456001
                                                                        00460001
   Select                                                               00470001
      When msgid = 'ARC0026E'  Then Call ARC0026E                       00480001
      When msgid = 'ARC0909E'  Then Call ARC0909E                       00490001
      Otherwise                                                         00526001
      mlwto = GLBVGET('AOTXT#')                                         00526203
      If mlwto = 1 Then Do i = 1 to AOTXT#                              00526303
         ret = GLBVGET('AOTXT'i)                                        00526403
         Say '>>'value('AOTXT'i)'<<' i                                  00526503
         End                                                            00526603
      Else Say '>>'AOTEXT'<<'                                           00526703
      End                                                               00527001
   End                                                                  00528001
                                                                        00529001
If AOTTYPE = 'CMD',                                                     00530001
 ! AOTTYPE = 'TOD' Then Do                                              00540001
   Select                                                               00550001
/*%INCLUDE AO$HELP */                                                   00560001
                                                                        00561001
      When activity = 'START' Then Do                                   00570001
         "TRAP DEL("Src.TrapId"*)"                                      00580001
                                                                        00590001
/*                                                                      00590105
         "TRAP ADD("Src.TrapId"ARC)",                                   00590201
          "WTO('ARC*')",                                                00590301
          "JOBNAME(DFHSM*)",                                            00590401
          "JOBTYPE(STC)",                                               00590501
          "ACTION('EX "Src.Exec"')",                                    00590601
          "LOG",                                                        00590701
          "ENABLE"                                                      00590801
*/                                                                      00590905
                                                                        00591001
/*                                                                      00591101
   ARC0026E JOURNALING DISABLED DUE TO errortext. MIGRATION, BACKUP,    00591201
            DUMP, TAPECOPY, TAPEREPL, RECYCLE, ARECOVER, AUDIT,         00591301
            AND EXPIREBV HELD                                           00591401
*/                                                                      00592001
         "TRAP ADD("Src.TrapId"ARC0026E)",                              00592102
          "WTO('ARC0026E *')",                                          00592202
          "JOBNAME(DFHSM*)",                                            00592302
          "JOBTYPE(STC)",                                               00592402
          "ACTION('EX "Src.Exec"')",                                    00592502
          "LOG",                                                        00592602
          "ENABLE"                                                      00592702
                                                                        00592802
                                                                        00593001
/*                                                                      00600001
   ARC0909E (MCDS CONTROL | BCDS CONTROL | OCDS CONTROL | JOURNAL)      00611001
            DATA SET IS ABOUT percent% FULL                             00611101
*/                                                                      00620001
         "TRAP ADD("Src.TrapId"ARC0909E)",                              00710001
          "WTO('ARC0909E *')",                                          00720001
          "JOBNAME(DFHSM*)",                                            00730001
          "JOBTYPE(STC)",                                               00740001
          "ACTION('EX "Src.Exec"')",                                    00750001
          "LOG",                                                        00760001
          "ENABLE"                                                      00770001
                                                                        00780001
         End                                                            01050001
                                                                        01060001
      When activity = 'STOP' Then Do                                    01352002
         "TRAP DEL("Src.TrapId"*)"                                      01353002
         End                                                            01354002
                                                                        01360001
      Otherwise                                                         01370001
      Queue "Exec" Src.Exec "does not support activity" activity        01380001
      End                                                               01390001
   End                                                                  01400001
/*%INCLUDE AO$INFO */                                                   01410001
Return                                                                  01420001
                                                                        01430001
                                                                        01440001
ARC0026E:                                                               01450002
                                                                        01470001
/*                                                                      01470102
   ARC0026E JOURNALING DISABLED DUE TO errortext. MIGRATION, BACKUP,    01470202
            DUMP, TAPECOPY, TAPEREPL, RECYCLE, ARECOVER, AUDIT,         01470302
            AND EXPIREBV HELD                                           01470402
*/                                                                      01470502
                                                                        01470602
   RC = aom$sms('ONCALL-MVS' AOTEXT)                                    01470702
   Return                                                               01470802
                                                                        01470902
ARC0909E:                                                               01471002
                                                                        01471102
/*                                                                      01471201
   ARC0909E (MCDS CONTROL | BCDS CONTROL | OCDS CONTROL | JOURNAL)      01472001
            DATA SET IS ABOUT percent% FULL                             01473001
*/                                                                      01474001
                                                                        01520001
   enqRC = enqueue('AFOPER', AOTRAP, 'STEP', 'EXCL', 'USE')             01530001
   If enqRC > 0 Then Do                                                 01531001
      Say '++' Src.Exec':' AOTRAP 'enqueue failed, RC='enqRC            01532001
      Return                                                            01533001
      End                                                               01534001
                                                                        01540001
   Parse Var AOTEXT . 'ARC0909E' dstype 'DATA SET' . percent '%' .      01550001
   dstype = word(dstype,1)                                              01551001
                                                                        01552001
   Select                                                               01553001
      When dstype = 'MCDS' Then Nop                                     01554001
      When dstype = 'BCDS' Then Nop                                     01554101
      When dstype = 'OCDS' Then Nop                                     01554201
      When dstype = 'JOURNAL' Then Do                                   01554301
/*                                                                      01554401
   ARC0909E JOURNAL DATA SET IS ABOUT 080% FULL                         01554501
                                                                        01554601
   ARC0740I CDS BACKUP STARTING AT 17:04:24 ON                          01554701
   ARC0740I (CONT.) 2005/09/07, SYSTEM IPO2, TO DASD IN                 01554801
   ARC0740I (CONT.) PARALLEL MODE, DATAMOVER=HSM                        01554901
                                                                        01555001
   ARC0742I BACKUP FOR MCDS STARTING AT 17:05:28 ON                     01555101
   ARC0742I (CONT.) 2005/09/07, BACKUP COPY TECHNIQUE                   01555201
   ARC0742I (CONT.) IS UNDEFINED                                        01555301
   ARC0742I BACKUP FOR BCDS STARTING AT 17:05:28 ON                     01555401
   ARC0742I (CONT.) 2005/09/07, BACKUP COPY TECHNIQUE                   01555501
   ARC0742I (CONT.) IS UNDEFINED                                        01555601
   ARC0742I BACKUP FOR OCDS STARTING AT 17:05:28 ON                     01555701
   ARC0742I (CONT.) 2005/09/07, BACKUP COPY TECHNIQUE                   01555801
   ARC0742I (CONT.) IS UNDEFINED                                        01555901
   ARC0750I BACKUP FOR JRNL STARTING AT 17:05:29, ON                    01556001
   ARC0750I (CONT.) 2005/09/07                                          01556101
                                                                        01556201
   ARC0743I JRNL SUCCESSFULLY BACKED UP TO                              01556301
   ARC0743I (CONT.) HSM.JRNL.BACKUP.V0004728, ON                        01556401
   ARC0743I (CONT.) VOLUME(S) WORK09, TIME=17:05:49,                    01556501
   ARC0743I (CONT.) DATE=2005/09/07                                     01556601
   ARC0743I OCDS SUCCESSFULLY BACKED UP TO                              01556701
   ARC0743I (CONT.) HSM.OCDS.BACKUP.V0004728, ON                        01556801
   ARC0743I (CONT.) VOLUME(S) WORK09, TIME=17:05:50,                    01556901
   ARC0743I (CONT.) DATE=2005/09/07                                     01557001
   ARC0743I MCDS SUCCESSFULLY BACKED UP TO                              01557101
   ARC0743I (CONT.) HSM.MCDS.BACKUP.V0004728, ON                        01557201
   ARC0743I (CONT.) VOLUME(S) WORK09, TIME=17:05:54,                    01557301
   ARC0743I (CONT.) DATE=2005/09/07                                     01557401
   ARC0743I BCDS SUCCESSFULLY BACKED UP TO                              01557501
   ARC0743I (CONT.) HSM.BCDS.BACKUP.V0004728, ON                        01557601
   ARC0743I (CONT.) VOLUME(S) WORK09, TIME=17:06:24,                    01557701
   ARC0743I (CONT.) DATE=2005/09/07                                     01557801
                                                                        01557901
   ARC0581I INTERVAL MIGRATION ENDED SUCCESSFULLY AT                    01558001
   ARC0581I (CONT.) 17:06:32 ON 2005/09/07                              01558101
                                                                        01558201
   ARC0748I LAST SUCCESSFUL CDS BACKUP-SET QUALIFIER IS                 01558301
   ARC0748I (CONT.) V0004738                                            01558401
                                                                        01558501
   ARC0741I CDS BACKUP ENDING AT 17:06:37 ON 2005/09/07,                01558601
   ARC0741I (CONT.)  STATUS=SUCCESSFUL                                  01558701
*/                                                                      01558801
         "WAIT WTO('ARC0740I *')",                                      01558901
              "AFTER('OPER ''F "jobstep(AOJNAME)",BACKVOL CDS''')",     01559004
              "SYSID(&AOSYSID)",                                        01559101
              "ASID(&AOASID)",                                          01559205
              "SECONDS(60)"                                             01559301
                                                                        01559401
         RC = GLBVGET('AOCASE')                                         01559501
                                                                        01559601
         Select                                                         01559701
            When AOCASE = 1 Then Do                                     01559801
               End                                                      01560001
            When AOCASE = 11 Then Do   /* time out */                   01560101
               End                                                      01560201
            Otherwise                                                   01560301
            End                                                         01560401
                                                                        01560501
         End                                                            01560601
      Otherwise                                                         01560701
      End                                                               01561001
   Return                                                               01570001
                                                                        02189301
                                                                        02189401
/*%INCLUDE AO$ERROR */                                                  02189501
                                                                        02189601
