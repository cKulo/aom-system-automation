/* Rexx */                                                              00010008
/*%Copyright Copyright (c) 2003.  Christian Kulovits  */                00020008
/*%Copyright All Rights Reserved.  */                                   00030008
/*%Copyright Version 01.20  2008.02.21   14:54:02.658652 */             00031019
/*                                                                      00040008
<help>                                                                  00050008
                                                                        00060008
   Perform activities necessary to run batch jobs successfully.         00070008
                                                                        00080008
   Monitor DFHSM on SY1, SY2:                                           00090019
     + If DFHSM is initialized on any monitored system, a CA-7          00100009
       resource is activated to allow new jobs to be submitted.         00101009
                                                                        00120008
     + If DFHSM is stopped, a CA-7 resource is set to prevent           00130009
       submission of jobs.                                              00140008
                                                                        00150008
   Available activities                                                 00160016
      START           Start monitoring                                  00170008
      START   BATCH                                                     00180008
      STOP    BATCH                                                     00190008
      CHECK  [BATCH]                                                    00200008
      CHECK   DFHSM                                                     00210009
      LOCK   [CA7]                                                      00220008
      UNLOCK [CA7]                                                      00230008
      STOP                                                              00240008
                                                                        00241009
</help>                                                                 00250008
*/                                                                      00260008
                                                                        00270008
/*%INCLUDE AO$EXC */                                                    00280008
/*%INCLUDE AO$TRACE */                                                  00290008
/*%INCLUDE AO$ARG */                                                    00300008
                                                                        00310008
Parse Upper Var Arg arg1 arg2 .                                         00320008
                                                                        00330008
If arg2 = '.' Then arg2 = ''                                            00340008
activity = space(arg1 arg2)                                             00350008
                                                                        00360008
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOMATNUM'                   00370012
Call SYSVGET 'AOSYSID', 'AOTASKAS'                                      00380018
                                                                        00390008
If AOTTYPE = "CMD" ! AOTTYPE = "WTO",                                   00391011
   Then If AOSYSID >< AOSID Then Return 8                               00392010
                                                                        00410008
Systems = "SY1 SY2"                                                     00410119
                                                                        00410212
RC = SHARVGET("SYSPLEX","POOLID")                                       00410312
If RC > 8 Then POOLID = 'SYSTEM'                                        00410414
          Else POOLID = 'SYSPLEX'                                       00410514
                                                                        00411009
If wordpos(AOSYSID, Systems) = 0 Then Return 8                          00420009
                                                                        00440008
                                                                        00450008
If AOTTYPE = 'WTO' Then Do                                              00460008
   Parse Var AOTEXT msgid .                                             00470008
   Select                                                               00480008
      When msgid = 'ARC0008I'  Then Do                                  00490009
         Call HsmStarted                                                00500009
         Call UnlockCA7                                                 00510009
         End                                                            00520008
      When msgid = 'ARC1522I',                                          00520109
         ! msgid = 'ARC1523I'  Then Do                                  00520209
         Call UnlockCA7                                                 00520309
         End                                                            00520409
      When msgid = 'ARC0016I' Then Do                                   00521009
         Call HsmStopping                                               00522009
         Call HsmCrossCheck                                             00522209
         If RC = 4 Then Call LockCA7                                    00522309
         End                                                            00524009
      When msgid = 'IEF404I',                                           00530009
         ! msgid = 'IEF450I'  Then Do                                   00550008
         Call HsmStopped                                                00561009
         Call HsmCrossCheck                                             00562009
         If RC = 4 Then Call LockCA7                                    00570009
         End                                                            00580008
      Otherwise                                                         00590008
      End                                                               00600008
   End                                                                  00610008
                                                                        00620008
If AOTTYPE = 'CMD',                                                     00630008
 ! AOTTYPE = 'TOD' Then Do                                              00640008
   Select                                                               00650008
/*%INCLUDE AO$HELP */                                                   00651009
      When activity = 'START' Then Do                                   00660008
         "TRAP DEL("Src.TrapId"*)"                                      00670008
                                                                        00680008
/*                                                                      00690008
   ARC0008I DFSMSHSM INITIALIZATION SUCCESSFUL                          00700008
*/                                                                      00710008
         "TRAP ADD("Src.TrapId"ARC0008I)",                              00720008
          "WTO('ARC0008I *')",                                          00730008
          "JOBNAME(DFHSM*)",                                            00740008
          "JOBTYPE(STC)",                                               00750008
          "ACTION('EX "Src.Exec"')",                                    00760008
          "LOG",                                                        00770008
          "ENABLE"                                                      00780008
                                                                        00790008
/*                                                                      00797009
   ARC1522I THIS HOST HAS TAKEN OVER THE PRIMARY HOST 096               00798009
   ARC1522I (CONT.) RESPONSIBILITIES FOR HOST 1 ON                      00799009
   ARC1522I (CONT.) SYSTEM IPO1                                         00799109
*/                                                                      00799209
         "TRAP ADD("Src.TrapId"ARC1522I)",                              00799309
          "WTO('ARC1522I *')",                                          00799409
          "JOBNAME(DFHSM*)",                                            00799509
          "JOBTYPE(STC)",                                               00799609
          "ACTION('EX "Src.Exec"')",                                    00799709
          "LOG",                                                        00799809
          "ENABLE"                                                      00799909
                                                                        00800009
/*                                                                      00800109
   ARC1523I THIS HOST HAS TAKEN BACK ITS PRIMARY HOST 422               00800209
   ARC1523I (CONT.) RESPONSIBILITIES FROM HOST 5 ON                     00800309
   ARC1523I (CONT.) SYSTEM IPO5                                         00800409
*/                                                                      00800509
         "TRAP ADD("Src.TrapId"ARC1523I)",                              00800609
          "WTO('ARC1523I *')",                                          00800709
          "JOBNAME(DFHSM*)",                                            00800809
          "JOBTYPE(STC)",                                               00800909
          "ACTION('EX "Src.Exec"')",                                    00801009
          "LOG",                                                        00801109
          "ENABLE"                                                      00801209
                                                                        00801309
/*                                                                      00802008
   ARC0016I * SHUTDOWN HAS BEEN REQUESTED                               00810008
*/                                                                      00820008
         "TRAP ADD("Src.TrapId"ARC0016I)",                              00830008
          "WTO('ARC0016I *')",                                          00840008
          "JOBNAME(DFHSM*)",                                            00850008
          "JOBTYPE(STC)",                                               00860008
          "ACTION('EX "Src.Exec"')",                                    00870008
          "LOG",                                                        00880008
          "ENABLE"                                                      00890008
                                                                        00900008
/*                                                                      00910008
   IEF404I * - ENDED - TIME=hh.mm.ss                                    00920008
*/                                                                      00930008
         "TRAP ADD("Src.TrapId"IEF404I)",                               00940008
          "WTO('IEF404I *')",                                           00950008
          "JOBNAME(DFHSM*)",                                            00960008
          "JOBTYPE(STC)",                                               00970008
          "ACTION('EX "Src.Exec"')",                                    00980008
          "LOG",                                                        00990008
          "ENABLE"                                                      01000008
                                                                        01010008
/*                                                                      01020008
   IEF450I * - ABEND=Sxxx Uxxxx REASON=00000000                         01030008
           TIME=hh.mm.ss                                                01040008
*/                                                                      01050008
         "TRAP ADD("Src.TrapId"IEF450I)",                               01060008
          "WTO('IEF450I *')",                                           01070008
          "JOBNAME(DFHSM*)",                                            01080008
          "JOBTYPE(STC)",                                               01090008
          "ACTION('EX "Src.Exec"')",                                    01100008
          "LOG",                                                        01110008
          "ENABLE"                                                      01120008
                                                                        01130008
         Call HsmCheck                                                  01140008
         End                                                            01150008
                                                                        01160008
      When activity = 'START BATCH' Then Do                             01170008
         Call HsmCrossCheck                                             01180008
         If RC = 0 Then Call UnlockCA7                                  01190008
         If RC > 0 Then Queue "START BATCH failed !"                    01200008
         End                                                            01210008
                                                                        01220008
      When activity = 'CHECK',                                          01230008
         ! activity = 'CHECK BATCH' Then Do                             01240008
         Call HsmCrossCheck                                             01250008
         End                                                            01260008
                                                                        01270008
      When activity = 'STOP BATCH',                                     01280008
         ! activity = 'LOCK',                                           01290008
         ! activity = 'LOCK CA7' Then Do                                01300008
         Call LockCA7                                                   01310008
         End                                                            01320008
                                                                        01330008
      When activity = 'UNLOCK',                                         01340008
         ! activity = 'UNLOCK CA7' Then Do                              01350008
         Call UnlockCA7                                                 01360008
         End                                                            01370008
                                                                        01380008
      When activity = 'CHECK DFHSM' Then Do                             01390009
         Call HsmCrossCheck                                             01400009
         End                                                            01410008
                                                                        01420008
      When activity = 'STOP' Then Do                                    01430008
         "TRAP DEL("Src.TrapId"*)"                                      01440008
         End                                                            01450008
                                                                        01460008
      Otherwise                                                         01470008
      Queue "Exec" Src.Exec "does not support activity" activity        01480008
      End                                                               01490008
   End                                                                  01500008
/*%INCLUDE AO$INFO */                                                   01510008
Return                                                                  01520008
                                                                        01530008
                                                                        01540008
HsmStopping:                                                            01550009
                                                                        01560008
   AOM.DFHSM.AOSYSID.Status = 'STOPPING'                                01580009
                                                                        01590009
   RC = SHARVPUT(POOLID,"AOM.DFHSM."AOSYSID".","CKPT")                  01610012
                                                                        01630009
   Return                                                               01640008
                                                                        01650008
                                                                        01660008
HsmStopped:                                                             01661009
                                                                        01662009
   AOM.DFHSM.AOSYSID.Status = 'STOPPED'                                 01664009
                                                                        01665009
   RC = SHARVPUT(POOLID,"AOM.DFHSM."AOSYSID".","CKPT")                  01666112
                                                                        01667009
   Return                                                               01669409
                                                                        01669509
                                                                        01669609
HsmStarted:                                                             01669709
                                                                        01669809
   AOM.DFHSM.AOSYSID.Status = 'STARTED'                                 01670309
                                                                        01670509
   RC = SHARVPUT(POOLID,"AOM.DFHSM."AOSYSID".","CKPT")                  01670712
                                                                        01670909
   Return RC                                                            01671309
                                                                        01671409
                                                                        01671509
HsmCheck:                                                               01671609
                                                                        01671709
   AOM.DFHSM.AOSYSID.Status = 'UNKNOWN'                                 01671809
   RC = SHARVGET(POOLID,"AOM.DFHSM."AOSYSID".")                         01672012
   OldStatus = value("AOM.DFHSM."AOSYSID".Status")                      01672112
                                                                        01672212
   If AOM.DFHSM.AOSYSID.Status >< 'STOPPING' Then Do                    01672709
      If active('DFHSM') Then AOM.DFHSM.AOSYSID.Status = 'STARTED'      01673209
                         Else AOM.DFHSM.AOSYSID.Status = 'STOPPED'      01673309
      End                                                               01673409
                                                                        01673509
   RC = SHARVPUT(POOLID,"AOM.DFHSM."AOSYSID".","CKPT")                  01673712
                                                                        01673809
   If OldStatus = 'STOPPED',                                            01673909
    ! OldStatus = 'STOPPING' Then RC = 4                                01674009
                             Else RC = 0                                01674109
   Return RC                                                            01674209
                                                                        01674309
                                                                        01674409
HsmCrossCheck:                                                          01675009
                                                                        01680008
   Call HsmCheck                                                        01690008
                                                                        01700008
   PlxSystems = ''                                                      01701014
   RC = PLXQUERY('SYSPLEX')                                             01710008
   If RC = 0 Then Do                                                    01720008
      Do s = 1 To PLXQUERY.0                                            01730008
         Parse Var PLXQUERY.s PlxSystem StatusUpdate .                  01740014
         PlxSystems = PlxSystems PlxSystem                              01750014
         If wordpos(PlxSystem, Systems) > 0 Then Do                     01751014
            AOM.DFHSM.PlxSystem.Status = 'UNKNOWN'                      01780014
            If POOLID = 'SYSPLEX' Then Do                               01791013
               RC = SHARVGET("SYSPLEX","AOM.DFHSM."PlxSystem".")        01791114
               End                                                      01791213
            Else Do                                                     01791313
               If AOSYSID = PlxSystem Then Do                           01791414
                  RC = SHARVGET("SYSTEM","AOM.DFHSM."PlxSystem".")      01791514
                  End                                                   01791613
               Else Do                                                  01791713
                  XVARS = XSHRVGET(PlxSystem, "AOM.DFHSM."PlxSystem".") 01791814
                  If length(XVARS) > 1 Then Do                          01791913
                     Parse Var XVARS dlm 2 RetCode (dlm) XVARS          01792013
                     Do Until length(XVARS) = 0                         01792113
                        Parse Var XVARS VarName (dlm),                  01792213
                                        VarValue (dlm) XVARS            01792313
                        RC = value(VarName, VarValue)                   01792413
                        End                                             01792513
                     End                                                01792613
                  End                                                   01792713
               End                                                      01792813
                                                                        01793013
            Queue "                         " strip(PlxSystem)":",      01800014
                   AOM.DFHSM.PlxSystem.Status                           01810014
            End                                                         01820008
         Else Do                                                        01821009
            Queue "                         " strip(PlxSystem)":",      01821114
                  "Not monitored"                                       01821209
            End                                                         01822009
         End                                                            01830008
      End                                                               01840008
                                                                        01850008
/* RC = SHARVGET("SYSPLEX","AOM.DFHSM.")*/                              01860014
                                                                        01861009
/* When SY1, SY2, SY5 are connected to the Common Recall Queue,         01930109
   and all these hosts have SETSYS PROMOTE(PRIMARYHOST(YES)) defined,   01930209
   only one instance of DFHSM is needed to process recalls for any      01930312
   system. */                                                           01930409
                                                                        01930509
/*                                                                      01930613
   "TRAP ADD("Src.Trapid"IXC360I"AOMATNUM")",                           01932912
     "WTO('IXC360I *')",                                                01933012
     "SYSID('"AOSYSID"')",                                              01933112
     "ASID('"AOTASKAS"')",                                              01933212
     "MATCHLIM(1)",                                                     01933312
     "ALTACT('TRAP DEL(&&AOTRAP)')"                                     01933412
     "SUP ENA NORETAIN NOLOG"                                           01933512
                                                                        01933612
   RC = REDIRECT("line.", "*")                                          01933712
   "OPER 'D XCF,STR,STRNM=(SYSARC_*)'"                                  01933812
   Do j = line.0 to 1 by -1                                             01933912
      Parse Var ConnName ConnId . ConnSys ConnJob ConnAsid ConnState    01934012
      If left(ConnName,1) = '-' Then Leave                              01934112
      If status = 'DUMP REQUIRED' Then,                                 01934212
         "OPER 'RO "aosid",S SMFDUMP,MAN="dsn"'"                        01934312
      End                                                               01934412
*/                                                                      01934513
                                                                        01934712
   Do i = 1 To words(Systems)                                           01934812
      System = word(Systems, i)                                         01934914
      If wordpos(System, PlxSystems) > 0 Then Do                        01935014
         If AOM.DFHSM.System.Status = 'STARTED' Then Do                 01935114
            RC = 0                                                      01935214
            Leave                                                       01935314
            End                                                         01935414
         Else RC = 4                                                    01935514
         End                                                            01935614
      Else Do                                                           01935714
         Queue "                         " strip(System)":",            01935814
               "Not active in sysplex"                                  01935914
         End                                                            01936114
      End                                                               01937012
                                                                        01940008
   Return RC                                                            01950008
                                                                        01960008
                                                                        01970008
LockCA7:                                                                01980008
/*                                                                      01990008
   Use the PRSQA command to activate a corequisite                      02000008
   resource. When a job is connected to a corequisite                   02010008
   resource and the resource usage type is N or active,                 02020008
   the corequisite resource must be activated using the                 02030008
   PRSQA command.  */                                                   02040008
                                                                        02050008
                                                                        02050217
   AOM.CA7.HSMLOCK = "UNKNOWN"                                          02050409
/* RC = SHARVGET("SYSPLEX","AOM.CA7.HSMLOCK")*/                         02051018
   RC = SHARVGET(POOLID,"AOM.CA7.HSMLOCK")                              02051118
                                                                        02051218
   If AOM.CA7.HSMLOCK >< "ACTIVATED" Then Do                            02052009
      RC = SHARVGET("SYSTEM","AOM.RACF.")                               02053017
      U7RC = õU7SVC("/LOGON "AOM.RACF.Userid";",                        02060017
                    "PRSQA,RSRC=HSM-LOCK;/LOGOFF", "FIFO")              02060117
      If U7RC = 0 Then AOM.CA7.HSMLOCK = "ACTIVATED"                    02060209
                  Else AOM.CA7.HSMLOCK = "UNKNOWN"                      02060309
/*    RC = SHARVPUT("SYSPLEX","AOM.CA7.HSMLOCK")*/                      02061018
      RC = SHARVPUT(POOLID,"AOM.CA7.HSMLOCK")                           02061118
      End                                                               02062009
   Else Do                                                              02063009
      Queue "LockCA7 bypassed, AOM.CA7.HSMLOCK is" AOM.CA7.HSMLOCK      02064009
      U7RC = 0                                                          02064109
      End                                                               02065009
                                                                        02066009
   Return U7RC                                                          02070009
                                                                        02080008
                                                                        02090008
UnlockCA7:                                                              02100008
                                                                        02110008
   /* Use the PRSQD command to deactivate a corequisite                 02120008
      resource activated by a PRSQA command. This command               02130008
      is the only way to deactivate a corequisite                       02140008
      resource.  */                                                     02150008
                                                                        02160008
   AOM.CA7.HSMLOCK = "UNKNOWN"                                          02181009
/* RC = SHARVGET("SYSPLEX","AOM.CA7.HSMLOCK")*/                         02182018
   RC = SHARVGET(POOLID,"AOM.CA7.HSMLOCK")                              02182118
                                                                        02183009
   If AOM.CA7.HSMLOCK >< "DEACTIVATED" Then Do                          02184009
      RC = SHARVGET("SYSTEM","AOM.RACF.")                               02184117
      U7RC = õU7SVC("/LOGON "AOM.RACF.Userid";",                        02184217
                    "PRSQD,RSRC=HSM-LOCK;/LOGOFF", "FIFO")              02185117
      If U7RC = 0 Then AOM.CA7.HSMLOCK = "DEACTIVATED"                  02186009
                  Else AOM.CA7.HSMLOCK = "UNKNOWN"                      02187009
/*    RC = SHARVPUT("SYSPLEX","AOM.CA7.HSMLOCK")*/                      02188018
      RC = SHARVPUT(POOLID,"AOM.CA7.HSMLOCK")                           02188118
      End                                                               02189009
   Else Do                                                              02189109
      Queue "UnlockCA7 bypassed, AOM.CA7.HSMLOCK is" AOM.CA7.HSMLOCK    02189209
      U7RC = 0                                                          02189309
      End                                                               02189409
                                                                        02189509
   Return U7RC                                                          02189609
                                                                        02190008
                                                                        02200008
/*%INCLUDE AO$ERROR */                                                  02210008
                                                                        02220008
