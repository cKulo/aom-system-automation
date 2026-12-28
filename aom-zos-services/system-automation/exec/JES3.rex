/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.51  2008.02.29   17:35:47.955451 */             00031050
/*                                                                      00040041
<help>                                                                  00041041
                                                                        00042041
   JES3                                                                 00043041
                                                                        00045041
   Available Activities                                                 00050541
                                                                        00050641
     START                                                              00050841
     START   INIT                                                       00050941
     START   SUCCESS                                                    00051041
     CLEAN   SPOOL                                                      00051241
     STATUS  SPOOL                                                      00051341
     MONITOR DSI                                                        00051441
     STOP                                                               00051541
     STOP    INIT                                                       00051641
     STOP    SUCCESS                                                    00051741
                                                                        00052341
     mfg Kulovits/ITSOC                                                 00052441
                                                                        00052541
</help>                                                                 00052641
*/                                                                      00052741
/*%INCLUDE AO$EXC */                                                    00053000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 arg3 .                                    00090023
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110012
activity = space(arg1 arg2)                                             00120012
                                                                        00130000
Parse Value RXJES3CP(),                                                 00140012
       With lcrc,                                                       00150012
            gcrc                                                        00160007
                                                                        00161007
Call SYSVGET 'AOSYSID'                                                  00170012
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOJNAME'                    00180043
Call SHARVGET "SYSTEM","SYS."                                           00180120
AOJ3GLBL = GetJes3GlobalSysName()                                       00181000
                                                                        00190000
If AOTTYPE = 'WTO' Then Do                                              00200034
                                                                        00200101
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00200201
   enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 30)      00201001
                                                                        00203001
   RC = SHARVGET("SYSTEM","AOM.JES3.")                                  00210012
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00220012
                         Else Parse Var AOTEXT msgid .                  00230012
   Select                                                               00240012
      When msgid = 'IAT3011' Then Call SpecifyJES3StartType             00250012
      When msgid = 'IAT3012' Then Call SelectJES3InishOrigin            00260012
      When msgid = 'IAT3027' Then Call SetJES3StartType 'CANCEL'        00261012
      When msgid = 'IAT3040' Then Call StatusOfJES3Processors           00270012
      When msgid = 'IAT3042' Then Call SetJES3StartType 'W'             00271012
      When msgid = 'IAT3045' Then Call ThisIsTheGlobal                  00272012
      When msgid = 'IAT3048' Then Call SetJES3StartType 'H'             00273012
      When msgid = 'IAT3049' Then Call SetJES3StartType 'W' /*'L'*/     00274036
      When msgid = 'IAT3100' Then Call JES3Started arg1                 00280048
      When msgid = 'IAT3807' Then Call ConfirmReturnCommand             00290012
      When msgid = 'IEF404I' Then Call JES3Ended                        00300012
      When msgid = 'IAT1017' Then Call JES3SpoolFull                    00302031
      When msgid = 'IAT1600' Then Call LimitExceeded                    00302141
      When msgid = 'IAT0900' Then Call DSIMonitorOldGlobal arg1         00303039
/*    When msgid = 'IAT0905' Then Call DSIMonitorOldGlobal arg1*/       00304048
      Otherwise                                                         00313012
      End                                                               00320012
   End                                                                  00330012
                                                                        00340000
If AOTTYPE = 'CMD',                                                     00350034
 ! AOTTYPE = 'TOD' Then Do                                              00360034
   Select                                                               00370012
   /*%INCLUDE AO$HELP */                                                00371038
      When activity = 'START' Then Do                                   00390512
         "TRAP DEL("Src.TrapId"*)"                                      00390633
         RC = SHARVDEL("SYSTEM", "AOM.JES3.ReplyID")                    00391025
         If arg3 >< '' Then Do                                          00391123
            Select                                                      00391323
               When arg3 = 'C'   Then Nop                               00391423
               When arg3 = 'L'   Then Nop                               00391523
               When arg3 = 'H'   Then Nop                               00391623
               When arg3 = 'HA'  Then Nop                               00391723
               When arg3 = 'HR'  Then Nop                               00391823
               When arg3 = 'HAR' Then Nop                               00391923
               When arg3 = 'W'   Then Nop                               00392023
               When arg3 = 'WA'  Then Nop                               00392123
               When arg3 = 'WR'  Then Nop                               00392223
               When arg3 = 'WAR' Then Nop                               00392323
               Otherwise                                                00392523
               arg3 = ''                                                00392623
               End                                                      00392723
            End                                                         00392823
         If arg3 = '' Then AOM.JES3.StartType = '?'                     00392923
                      Else AOM.JES3.StartType = arg3                    00393023
         RC = SHARVPUT("SYSTEM", "AOM.JES3.")                           00393125
/*                                                                      00393223
   IAT3011 SPECIFY JES3 START TYPE                                      00393323
   IAT3011 (C, L, H, HA, HR, HAR, W, WA, WR, WAR, OR CANCEL)            00394023
*/                                                                      00395000
         "TRAP ADD("Src.TrapId"IAT3011)",                               00396033
          "WTO('## IAT3011 *')",                                        00397000
          "ACTION('EX "Src.Exec"')",                                    00398000
          "LOG",                                                        00399000
          "ENABLE"                                                      00399100
/*                                                                      00399200
03 IAT3012 SELECT JES3 INISH ORIGIN (N M= OR U=), AND OPTIONAL EXIT PARM00399314
*/                                                                      00399400
         "TRAP ADD("Src.TrapId"IAT3012)",                               00399533
          "WTO('## IAT3012 SELECT JES3 INISH ORIGIN *')",               00399614
          "ACTION('EX "Src.Exec"')",                                    00399700
          "LOG",                                                        00399800
          "ENABLE"                                                      00399900
/*                                                                      00400012
   IAT3027 IPL REQUIRED FOR WARM OR COLD START                          00400112
*/                                                                      00400212
         "TRAP ADD("Src.TrapId"IAT3027)",                               00400333
          "WTO('IAT3027 IPL REQUIRED FOR WARM OR COLD START')",         00400412
          "ACTION('EX "Src.Exec"')",                                    00400512
          "LOG",                                                        00400612
          "ENABLE"                                                      00400712
/*                                                                      00400812
01 IAT3033 CONFIRM JES3 COLD START REQUEST (U) OR CANCEL                00400912
*/                                                                      00401012
         "TRAP ADD("Src.TrapId"IAT3033)",                               00401133
          "WTO('## IAT3033 CONFIRM JES3 COLD START REQUEST *')",        00401212
          "ACTION('EX "Src.Exec"')",                                    00401312
          "LOG",                                                        00401412
          "ENABLE"                                                      00401512
/*                                                                      00402012
   IAT3040 STATUS OF JES3 PROCESSORS IN COMPLEX                         00410000
   IAT3040 SY1     (  ), SY2     (  ), SY3     <  >, SY4     (  )       00420000
   IAT3040 SY5     (  )                                                 00421000
*/                                                                      00430000
         "TRAP ADD("Src.TrapId"IAT3040)",                               00440033
          "WTO('IAT3040 *')",                                           00450000
          "ACTION('EX "Src.Exec"')",                                    00460000
          "LOG",                                                        00470000
          "ENABLE"                                                      00480000
/*                                                                      00490000
   IAT3042 COLD OR WARM START REQUIRED, INITIALIZATION CKPT RECORD NOT  00500000
   VALID                                                                00510000
*/                                                                      00520000
         "TRAP ADD("Src.TrapId"IAT3042)",                               00530033
          "WTO('IAT3042 *')",                                           00540000
          "ACTION('EX "Src.Exec"')",                                    00550000
          "LOG",                                                        00560000
          "ENABLE"                                                      00570000
/*                                                                      00580000
   IAT3045 THIS PROCESSOR IS THE GLOBAL; START TYPE                     00590000
           MUST BE COLD [OR WARM [OR HOT/REFRESH]]                      00600000
*/                                                                      00610000
         "TRAP ADD("Src.TrapId"IAT3045)",                               00620033
          "WTO('IAT3045 *')",                                           00630000
          "ACTION('EX "Src.Exec"')",                                    00631000
          "LOG",                                                        00650000
          "ENABLE"                                                      00660000
/*                                                                      00670000
   IAT3048 'L' INVALID, THIS SYSTEM IS THE GLOBAL PROCESSOR             00680000
*/                                                                      00690000
         "TRAP ADD("Src.TrapId"IAT3048)",                               00691033
          "WTO('IAT3048 *')",                                           00692000
          "ACTION('EX "Src.Exec"')",                                    00693000
          "LOG",                                                        00694000
          "ENABLE"                                                      00695000
/*                                                                      00696012
   IAT3049 'H' INVALID, THE MAIN NAME OF THIS SYSTEM DOES NOT MATCH     00697012
           MAIN NAME OF THE PREVIOUS GLOBAL                             00697112
*/                                                                      00698012
         "TRAP ADD("Src.TrapId"IAT3049)",                               00699033
          "WTO('IAT3049 *')",                                           00700012
          "ACTION('EX "Src.Exec"')",                                    00710012
          "LOG",                                                        00720012
          "ENABLE"                                                      00730012
/*                                                                      00830000
   IAT3100 JES3 OS130 SYSTEM WARMSTART ON 1998.075 AS SY3               00840000
   IAT3100 JES3 OS130 SYSTEM  HOTSTART ON 1998.083 AS SY3               00850000
   IAT3100 JES3 OS130    LOCAL   START ON 1998.076 AS SY1               00860000
*/                                                                      00870000
         "TRAP ADD("Src.TrapId"IAT3100)",                               00880033
          "WTO('IAT3100 *')",                                           00890000
          "ACTION('EX "Src.Exec"')",                                    00900000
          "LOG",                                                        00910000
          "ENABLE"                                                      00920000
                                                                        00930000
         "OPER 'S JES3'"                                                01020000
         End                                                            01030012
                                                                        01040000
      When activity = 'START INIT' Then Do                              01041012
         "OPER '"gcrc"F,G,"AOSYSID",Select,MODE,ON'"                    01042012
         End                                                            01043012
                                                                        01044004
/*    When activity = 'START GLOBAL' Then Do                            01045039
         Call DSIStartGlobal arg3                                       01045139
         End*/                                                          01047039
                                                                        01048039
      When activity = 'START SUCCESS' Then Do                           01050012
         "TRAP DEL("Src.TrapId"*)"                                      01051033
/*                                                                      01120100
    *IAT1017 SPOOL PARTITION JES3PART HAS LESS THAN 20% SPACE REMAINING.01120200
             JOB SELECTION HAS                                          01120300
    *IAT1017 BEEN SUSPENDED                                             01120400
*/                                                                      01120500
         "TRAP ADD("Src.TrapId"IAT1017)",                               01120633
          "WTO('IAT1017 SPOOL PARTITION *')",                           01120732
          "ACTION('EX "Src.Exec"')",                                    01120800
          "LOG",                                                        01120900
          "ENABLE"                                                      01121000
                                                                        01122000
         "TRAP ADD("Src.TrapId"CLEANSPOOL)",                            01123633
          "TOD(23:30:00)",                                              01123731
          "INTERVAL(24:00:00)",                                         01123831
          "ACTION('EX "Src.Exec" ''CLEAN SPOOL''')",                    01123931
          "LOG",                                                        01124031
          "ENABLE"                                                      01124131
/*                                                                      01124241
    IAT1600 JOB PCICS3   (JOB03513) LINES EXCEEDED BY 110,000           01124341
    IAT1600 JOB PCICS3   (JOB03513) BYTES EXCEEDED BY 42,000K           01124441
*/                                                                      01124541
         "TRAP ADD("Src.TrapId"IAT1600)",                               01124641
          "WTO('IAT1600 * LINES EXCEEDED BY 3,000,000')",               01124741
          "ACTION('EX "Src.Exec"')",                                    01124841
          "WAIT",                                                       01124941
          "LOG",                                                        01125041
          "ENABLE"                                                      01125141
                                                                        01125241
/*                                                                      01126041
         Select                                                         01140012
            When AOSYSID = "SY1" Then Do                                01150012
               End                                                      01160012
            When AOSYSID = "SY2" Then Do                                01170012
               End                                                      01180012
            When AOSYSID = "SY3" Then Do                                01190012
               End                                                      01200012
            When AOSYSID = "SY4" Then Do                                01210012
               End                                                      01220012
            When AOSYSID = "SY5" Then Do                                01221012
               End                                                      01222012
            Otherwise                                                   01230012
            End */                                                      01240041
                                                                        01240141
         Call AOM$SYS 'START' /* reevaluate SYS. variables */           01241041
         End                                                            01250012
                                                                        01420000
      When activity = 'CLEAN SPOOL' Then Do                             01421041
         If AOJ3GLBL = AOSYSID Then Call JES3SpoolFull arg3             01422041
         End                                                            01423041
                                                                        01424041
      When activity = 'STATUS SPOOL' Then Do                            01424141
         If AOJ3GLBL = AOSYSID Then Call JES3SpoolStatus arg3           01424241
         End                                                            01424341
                                                                        01424441
      When activity = 'MONITOR DSI' Then Do                             01425041
         OldGlobal = arg3                                               01426041
         "TRAP DEL("Src.TrapId"DSI*)"                                   01427041
                                                                        01428041
         "TRAP ADD("Src.TrapId"DSIIAT0900)",                            01429041
          "WTO('IAT0900 DSI - SWITCH GLOBAL DEVICES')",                 01429141
          "ACTION('EX "Src.Exec" ''"OldGlobal"''')",                    01429241
          "LOG",                                                        01429341
          "ENABLE"                                                      01429441
                                                                        01429541
/*       "TRAP ADD("Src.TrapId"DSIIAT0905)",                            01429648
          "WTO('IAT0905 DSI - STARTED*')",                              01429747
          "ACTION('EX "Src.Exec" ''"OldGlobal"''')",                    01429841
          "LOG",                                                        01429941
          "ENABLE" */                                                   01430048
                                                                        01430141
/*                                                                      01430248
         *IAT3100 JES3 z1.9.0   SYSTEM  HOTSTART ON 2008.057 AS SY3     01430348
*/                                                                      01430448
         "TRAP ADD("Src.TrapId"IAT3100)",                               01430550
          "WTO('IAT3100 *')",                                           01430649
          "ACTION('EX "Src.Exec" ''"OldGlobal"''')",                    01430749
          "LOG",                                                        01430849
          "ENABLE"                                                      01430949
                                                                        01431541
/*       "TRAP ADD("Src.TrapId"DSIIXC101I)",                            01431641
          "WTO('IXC101I SYSPLEX PARTITIONING IN PROGRESS FOR",          01431741
                OldGlobal "*')",                                        01431841
          "ACTION('EX "Src.Exec"')",                                    01431941
          "LOG",                                                        01432041
          "ENABLE"*/                                                    01432141
                                                                        01432241
         End                                                            01432341
                                                                        01432441
      When activity = 'STOP' Then Do                                    01432512
         If AOJ3GLBL = AOSYSID Then Do   /* DSI required ? */           01432612
            NewGlobal = DSIGetNewGlobal()                               01432739
            If length(NewGlobal) > 0 Then Do                            01432839
               Call DSIStartNewGlobal NewGlobal                         01432939
               Call DSIStopOldGlobal                                    01433039
               End                                                      01433139
            End                                                         01433212
         Call StopJES3Main                                              01434040
         End                                                            01435212
                                                                        01560000
      When activity = 'STOP INIT' Then Do                               01561012
         "OPER '"gcrc"F,G,"AOSYSID",Select,MODE,OFF'"                   01569612
         End                                                            01569712
                                                                        01569804
      When activity = 'STOP SUCCESS' Then Do                            01574039
         "TRAP DEL("Src.TrapId"*)"                                      01580033
         End                                                            01690012
                                                                        01700000
      Otherwise                                                         01730012
/*%INCLUDE AO$EVENT */                                                  01740024
      End                                                               01750012
   End                                                                  01760012
                                                                        01761038
/*%INCLUDE AO$INFO */                                                   01762038
Return                                                                  01763038
                                                                        01780000
                                                                        01790000
StatusOfJES3Processors: Procedure Expose aotext aosid gcrc AOM. Src.    01800038
                                                                        01801000
/*                                                                      01810000
   IAT3040 STATUS OF JES3 PROCESSORS IN JESXCF GROUP P1                 01832038
   IAT3040 SY1     (DS), SY2     <  >, SY3     (  ), SY4     (  )       01833038
*/                                                                      01840000
   If match(AOTEXT,"IAT3040 STATUS OF JES3 *") Then Do                  01840138
      AOM.JES3.StartType = '?'                                          01840301
      RC = SHARVGET("SYSTEM","AOM.JES3.StartType")                      01840423
      Parse Var AOTEXT . "IN JESXCF GROUP" xcfgn .                      01840538
      AOM.JES3.XCF.Group = strip(xcfgn)                                 01840638
      AOM.JES3.Main.All.State = ''                                      01840701
                                                                        01840938
      RC = REDIRECT("line.", "*")                                       01841038
      "OPER 'D OPDATA,PREFIX' RESP"                                     01841138
      RC = REDIRECT("OFF")                                              01841238
                                                                        01841338
      Do l = 1 to line.0                                                01841438
         Parse Var line.l Prefix Owner System Scope Remove Faildsp      01841538
         If AOM.JES3.XCF.Group = Prefix Then leave                      01841638
         End                                                            01842238
      If l > line.0 Then Do                                             01842338
         Call INFO "Exec" Src.Exec ": No JES3 Global Main found"        01842438
         AOM.JES3.StartType = 'H'                                       01842638
         End                                                            01842738
      Else Do                                                           01842838
         Call INFO "Exec" Src.Exec ": JES3 Global Main found on",       01842938
                                   "system" System                      01843038
         AOM.JES3.StartType = 'L'                                       01843138
         End                                                            01843238
                                                                        01843338
      RC = SHARVPUT("SYSTEM","AOM.JES3.")                               01843412
      Return                                                            01843512
      End                                                               01843612
                                                                        01843701
   RC = SHARVGET("SYSTEM","AOM.JES3.XCF.")                              01844038
   Parse Var aotext "IAT3040 " text                                     01860012
   Do i = 1 by 1 Until length(text) = 0                                 01870012
      Parse Var text 1 m.i 9 . 10 status 12 . 15 text                   01880012
      m = strip(m.i)                                                    01890012
      AOM.JES3.Main.m.Name = m                                          01900001
      AOM.JES3.Main.m.State = status                                    01910001
      AOM.JES3.Main.All.State = AOM.JES3.Main.All.State !! status       01920001
                                                                        01921038
      AOM.JES3.Main.m.XCFState = '?'                                    01921138
      RC = PLXQUERY('GROUP', AOM.JES3.XCF.GROUP, m)                     01922038
      If RC = 0 Then Do                                                 01923038
         Parse Var PLXQUERY.1 1 xcfmbr 16 . 18 xcfst 25 .               01924038
         AOM.JES3.Main.m.XCFState = strip(xcfst)                        01924238
         End                                                            01939938
      End                                                               01940012
                                                                        02080000
   RC = SHARVPUT("SYSTEM","AOM.JES3.")                                  02210012
   Return                                                               02220012
                                                                        02360000
                                                                        02382000
                                                                        02382400
SpecifyJES3StartType: Procedure Expose aotext aosid AOM.                02382512
                                                                        02383000
/*                                                                      02390000
      IAT3011 SPECIFY JES3 START TYPE                                   02400000
   01 IAT3011 (C, L, H, HA, W, WA, WR, WAR, OR CANCEL)                  02410000
*/                                                                      02420000
                                                                        02430000
   WaitWTOR = 60                                                        02431038
                                                                        02432009
   If AOM.JES3.StartType = '?' Then Do                                  02440012
      Select                                                            02441012
         When strip(AOM.JES3.Main.All.State) = "" Then Do               02442012
/*          AOM.JES3.StartType = 'W' */                                 02443012
            AOM.JES3.StartType = 'H'                                    02443128
            End                                                         02444012
         When AOM.JES3.Main.AOSID.State = " " Then Do                   02445012
            AOM.JES3.StartType = 'L'                                    02446001
            End                                                         02447012
         When AOM.JES3.Main.AOSID.State = "UP" Then Do                  02448012
/*          AOM.JES3.StartType = 'W' */                                 02449011
            AOM.JES3.StartType = 'L'                                    02449111
            WaitWTOR = 60                                               02449209
            End                                                         02449312
         When AOM.JES3.Main.AOSID.State = "DS" Then Do                  02449412
            AOM.JES3.StartType = 'L'                                    02449501
            End                                                         02449612
         Otherwise                                                      02449712
         End                                                            02449812
      End                                                               02449912
                                                                        02450001
   Call GLBVGET 'AOREPID'                                               02460012
   Call ZREPLY AOREPID, AOM.JES3.StartType, WaitWTOR                    02475012
   AOM.JES3.StartType = '?'                                             02476001
   RC = SHARVPUT("SYSTEM", "AOM.JES3.StartType")                        02477025
   Return                                                               02479012
                                                                        02480000
                                                                        02490000
SetJES3StartType: Procedure Expose AOM.                                 02491012
                                                                        02492000
   Parse Arg p .                                                        02493012
                                                                        02494000
   AOM.JES3.StartType = p                                               02495000
   RC = SHARVPUT("SYSTEM", "AOM.JES3.StartType")                        02496025
                                                                        02497000
   Return                                                               02498012
                                                                        02499000
                                                                        02499100
SelectJES3InishOrigin: Procedure                                        02500012
/*                                                                      02510000
   03 IAT3012 Select JES3 INISH ORIGIN (N M= OR U=), AND                02520012
      OPTIONAL Exit PARM                                                02530012
*/                                                                      02540000
   Call GLBVGET 'AOREPID'                                               02550012
   Call ZREPLY AOREPID, 'N', 20                                         02570012
   Return                                                               02580012
                                                                        02590000
                                                                        02600000
ThisIsTheGlobal: Procedure Expose aotext aosid                          02601012
/*                                                                      02602000
IAT3045 THIS PROCESSOR IS THE GLOBAL; START TYPE                        02603000
        MUST BE COLD [OR WARM [OR HOT/REFRESH]]                         02604000
*/                                                                      02605000
   Select                                                               02606012
      When match(aotext,"HOT")  Then AOM.JES3.StartType = 'H'           02607012
      When match(aotext,"WARM") Then AOM.JES3.StartType = 'W'           02608012
      When match(aotext,"COLD") Then AOM.JES3.StartType = 'C'           02609012
      Otherwise                                                         02609112
      End                                                               02609212
   RC = SHARVPUT("SYSTEM", "AOM.JES3.StartType")                        02609325
   Return                                                               02609412
                                                                        02609500
                                                                        02609600
JES3Started: Procedure Expose aotext aosid gcrc Src.                    02610050
/*                                                                      02620000
   IAT3100 JES3 OS130 SYSTEM WARMSTART ON 1998.075 AS SY3               02630000
   IAT3100 JES3 OS130 SYSTEM  HOTSTART ON 1998.083 AS SY3               02640000
   IAT3100 JES3 OS130    LOCAL   START ON 1998.076 AS SY1               02650000
*/                                                                      02660000
   Parse Arg OldGlobal                                                  02661048
                                                                        02662048
   Parse Var aotext 'IAT3100 JES3 ' rel type ' ON ' date ' AS ' sid     02670012
                                                                        02680000
   Select                                                               02681012
      When word(type,1) = 'SYSTEM' Then Do                              02682012
         If OldGlobal >< '' Then Do                                     02682148
            "OPER '*S,"OldGlobal",FLUSH'"                               02682248
            "TRAP DEL("Src.TrapId"DSI*)"                                02682348
            End                                                         02682448
         "OPER '"gcrc"S JSS'"                                           02682500
         "OPER '"gcrc"X,DR,M=S"AOSID"0'"                                02682600
         "OPER '"gcrc"X,DR,M=VTS'"                                      02682700
         End                                                            02683012
      When word(type,1) = 'LOCAL' Then Do                               02683112
         "OPER '"gcrc"V,"AOSID",ONLINE'"                                02683248
         "OPER '"gcrc"X,DR,M=S"AOSID"0'"                                02683348
         End                                                            02683448
      Otherwise                                                         02684012
      End                                                               02685012
                                                                        02720000
   Return                                                               02730012
                                                                        02740000
                                                                        02750000
StopJES3Main:                                                           02751012
                                                                        02751112
   "TRAP DEL("Src.TrapId"*)"                                            02752033
   /*                                                                   02753012
      09 IAT3807 CONFIRM "Return" COMMAND FOR **LOCAL**  SY3            02754012
   */                                                                   02755012
   "TRAP ADD("Src.TrapId"IAT3807)",                                     02756033
    "WTO('## IAT3807 CONFIRM *')",                                      02757012
    "ACTION('EX "Src.Exec"')",                                          02758012
    "LOG",                                                              02759012
    "ENABLE"                                                            02759112
                                                                        02759212
   Parse Var SYS.SYSJES JES3 JesLevel .                                 02759321
   select                                                               02759418
      when JesLevel = 'OS2.10.0' then pw = ''                           02759521
      when JesLevel = 'OS2.9.0' then pw = ',PASSWORD'                   02759621
      when JesLevel = 'OS2.8.0' then pw = ',PASSWORD'                   02759921
      when JesLevel = 'OS2.6.0' then pw = ',PASSWORD'                   02760021
      when JesLevel = 'OS2.4.0' then pw = ',PASSWORD'                   02760121
      otherwise                                                         02760218
      pw = ''                                                           02760318
      end                                                               02760418
                                                                        02760518
   "OPER '"lcrc"RETURN"pw"'"                                            02760629
   Return                                                               02760712
                                                                        02760812
                                                                        02760912
ConfirmReturnCommand: Procedure Expose aotext aosid                     02761012
/*                                                                      02770000
09 IAT3807 CONFIRM "Return" COMMAND FOR **LOCAL**  SY3      (CONTINUE (U02780012
   OR CANCEL)                                                           02790000
28 IAT3807 CONFIRM "Return" COMMAND FOR **GLOBAL** SY2      (CONTINUE (U02791012
*/                                                                      02800000
   Parse Var aotext repid ' IAT3807' . '**' type '**' sid .             02810012
                                                                        02820000
   Select                                                               02830012
      When type = "LOCAL" Then Do                                       02840012
         Call ZREPLY repid, 'U', 20                                     02860012
         End                                                            02870012
      When type = "GLOBAL" Then Do                                      02880012
         Call ZREPLY repid, 'U', 30                                     02890022
         End                                                            02900012
      Otherwise                                                         02910012
      End                                                               02920012
                                                                        02930000
   Return                                                               02940012
                                                                        02950000
                                                                        02960000
DoCMD:                                                                  02970000
                                                                        02980000
   Parse Arg cmd                                                        02990012
                                                                        03000000
   "TRAP ADD("Src.TrapId''right(value('id',id+1),8,'0')")",             03010033
    "TOD(*)",                                                           03020000
    "ACTION('OPER ''"cmd"''')"                                          03030000
                                                                        03040000
   Return                                                               03050012
                                                                        03060000
                                                                        03266400
GetJes3GlobalSysName: Procedure                                         03266512
                                                                        03266600
   Numeric digits 10                     /* allow for fullword addr */  03266712
   CVT      = c2d(storage(10,4))                                        03266812
   JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */           03266912
   SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */            03267012
   Do While SSCT > 0                                                    03268012
      SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */  03269012
      If SSCTSNAM = 'JES3' Then Do                                      03270012
         SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                        03271012
         MPC = c2d(storage(d2x(SSCTSSVT+780),4))                        03272012
         Do While MPC > 0                                               03273012
            Main = ''                                                   03273100
            MPSYSTEM = storage(d2x(MPC+90),1)                           03274012
            If bitand(MPSYSTEM,'10'x) = '10'x Then Main = 'GLOBAL'      03274112
            If bitand(MPSYSTEM,'08'x) = '08'x Then Main = 'LOCAL'       03274212
            If Main = 'GLOBAL' Then Do                                  03274312
               MPNAME = strip(storage(d2x(MPC+56),8))                   03274412
               Return MPNAME                                            03274512
               End                                                      03274712
            MPC = c2d(storage(d2x(mpc),4))                              03274812
            End                                                         03274912
         Return ''                                                      03275012
         End                                                            03275112
      SSCT = c2d(storage(SSCT+4),4)                                     03275212
      End                                                               03275312
                                                                        03275400
   Return ''                                                            03275512
                                                                        03275600
                                                                        03275700
GetJes3LocalSysNames: Procedure                                         03275812
                                                                        03276000
   Numeric digits 10                                                    03276112
   CVT      = c2d(storage(10,4))                                        03276212
   JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */           03276312
   SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */            03276412
   Buffer = ''                                                          03276500
   iLocal = 0                                                           03276600
   Do While SSCT > 0                                                    03276712
      SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */  03276812
      If SSCTSNAM = 'JES3' Then Do                                      03276912
         SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                        03277012
         /* Test If the active Main is the Global */                    03277112
         ActMPC = c2d(storage(d2x(SSCTSSVT+776),4))                     03277212
         ActMPSYSTEM = storage(d2x(ActMPC+90),1)                        03277312
         If bitand(ActMPSYSTEM,'50'x) = '50'x Then Do                   03277412
            MPC = c2d(storage(d2x(SSCTSSVT+780),4))                     03277512
            Do While MPC > 0                                            03277612
               MPSYSTEM = storage(d2x(MPC+90),1)                        03277712
               Status = 'RESET'                                         03277800
               /* This is a Local main ? */                             03277900
               If bitand(MPSYSTEM,'08'x) = '08'x Then Do                03278012
                  iLocal = iLocal + 1                                   03278100
                  MPNAME = strip(storage(d2x(MPC+56),8))                03278212
                  MPLFLG = storage(d2x(MPC+788),1)                      03278312
                  /* Local Main is ipled ? */                           03278400
                  If bitand(MPLFLG,'10'x) = '10'x Then Status = 'IPLED' 03278512
                  Buffer = Buffer MPNAME Status                         03279100
                  End                                                   03279212
               MPC = c2d(storage(d2x(mpc),4))                           03279312
               End                                                      03279412
            If iLocal > 0 Then RetCode = 0                              03279512
                          Else RetCode = 4                              03279612
            Return 0 iLocal space(Buffer)                               03279712
            End                                                         03279812
         Else Return 8 /* This is not the Global */                     03279912
         End                                                            03280012
      SSCT = c2d(storage(SSCT+4),4)                                     03280112
      End                                                               03280212
                                                                        03280300
   Return 12 /* JES3 Subsystem not found */                             03280412
                                                                        03280500
                                                                        03280600
DSIGetNewGlobal: Procedure                                              03280739
                                                                        03280800
   Parse Value GetJes3LocalSysNames(),                                  03280912
          With frc Locals Data                                          03281012
                                                                        03281100
   If frc = 0 Then Do i = 1 to Locals                                   03281239
      Parse Value Data With Local Status Data                           03281512
      If Status = 'IPLED' Then Do                                       03281612
         reply = '?'                                                    03281712
         Do Until reply.status = 'ok'                                   03281812
            "WTOR 'JES3 DSI to Main "Local", enter ''Y'' or ''N'';",    03281912
                  "Default = ''Y'' after 30 secs'",                     03282039
                  "MSGID(!AOM000A)",                                    03282112
                  "ROUT(1)",                                            03282212
                  "DESC(2)",                                            03282312
                  "REPLY(REPLY)",                                       03282412
                  "TIMEOUT(30,'Y')"                                     03282539
                                                                        03283212
            Call GLBVGET('REPLY')                                       03283312
            Upper reply                                                 03283412
            Select                                                      03283512
               When reply = 'Y' Then Do                                 03283612
                  reply.status = 'ok'                                   03283712
                  End                                                   03283812
               When reply = 'N' Then Do                                 03283912
                  reply.status = 'ok'                                   03284012
                  End                                                   03284112
               Otherwise                                                03284212
                  "WTO 'Invalid Reply'",                                03284312
                       "MSGID(!AOM000I)",                               03284412
                       "ROUT(1)"                                        03284512
               End                                                      03284612
            End                                                         03284712
                                                                        03284812
         If reply = 'Y' Then Return Local                               03284939
                                                                        03285039
         "WTO 'DSI request canceled by operator'",                      03285139
              "MSGID(!AOM000I)",                                        03286039
              "ROUT(1)",                                                03286139
              "DESC(2)"                                                 03286239
         Return ""                                                      03286339
         End                                                            03286412
      End                                                               03286512
   "WTO 'No JES3 local node found in JESPLEX, DSI not available !'",    03286612
        "MSGID(!AOM000I)",                                              03286712
        "ROUT(1)",                                                      03286812
        "DESC(2)"                                                       03286912
   Return ""                                                            03287039
                                                                        03287112
                                                                        03287212
DSIStartNewGlobal: Procedure expose AOJ3GLBL AOSYSID Src.               03287339
                                                                        03287412
   Parse Arg NewGlobal                                                  03287539
                                                                        03287639
   If AOSYSID >< AOJ3GLBL Then Do                                       03288239
      Say "Invalid on local main"                                       03288339
      Return 4                                                          03288439
      End                                                               03288539
                                                                        03288639
   "WAIT WTO('IAT0915 DSI - REVIEW LOCAL DSI PROCEDURE *',",            03288739
            "'IAT7130 ''*X,DSI '' REJECTED, DEVICE IN USE'),",          03288839
        "SYSID("NewGlobal")",                                           03289039
        "SECONDS(20)",                                                  03289139
        "AFTER('OPER ''*X,DSI'' SYSID("NewGlobal")')"                   03289239
   RC=GLBVGET('AOCASE')                                                 03289339
   Select                                                               03290039
      When AOCASE=1 Then Do                                             03290139
         "WAIT WTO('IAT0910 DSI - DISABLE OLD GLOBAL *')",              03290339
              "SYSID("NewGlobal")",                                     03290539
              "SECONDS(20)",                                            03290639
              "AFTER('OPER ''*S,DSI'' SYSID("NewGlobal")')"             03290739
         RC=GLBVGET('AOCASE')                                           03290839
         Select                                                         03290939
            When AOCASE=1 Then Do                                       03291039
               "OPER 'AOM EX "Src.Exec" ''MONITOR DSI "AOSYSID"'''",    03291139
                    "SYSID("NewGlobal")"                                03291339
               "WAIT SECONDS(10)"                                       03291439
               End                                                      03291739
            When AOCASE=11 Then Do   /* time out */                     03292139
               Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"     03292239
               End                                                      03292339
            Otherwise Nop                                               03292439
            End                                                         03292539
         End                                                            03292639
      When AOCASE=2  Then Do                                            03292739
         Call INFO "Exec" Src.Exec ": DSI already in progress"          03292839
         End                                                            03292939
      When AOCASE=11 Then Do   /* time out */                           03293039
         Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"           03293139
         End                                                            03293239
      Otherwise Nop                                                     03293339
      End                                                               03293439
   Return 0                                                             03294739
                                                                        03294839
                                                                        03294939
DSIStopOldGlobal: Procedure Expose AOJ3GLBL AOSYSID Src.                03295039
                                                                        03295139
   "WAIT WTO('IAT0920 DSI - CHECK GLOBAL DSI PROCEDURE *',",            03295939
            "'IAT7130 ''*X,DSI '' REJECTED, DEVICE IN USE')",           03296039
        "SECONDS(20)",                                                  03296239
        "AFTER('OPER ''*X,DSI''')"                                      03296339
   RC=GLBVGET('AOCASE')                                                 03296439
   Select                                                               03296539
      When AOCASE=1 Then Do                                             03296639
         "OPER '*S,DSI'"                                                03297039
         End                                                            03298239
      When AOCASE=2  Then Do                                            03298339
         Call INFO "Exec" Src.Exec ": DSI already in progress"          03298439
         End                                                            03298539
      When AOCASE=11 Then Do   /* time out */                           03298639
         Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"           03298739
         End                                                            03298839
      Otherwise Nop                                                     03298939
      End                                                               03299039
   Return 0                                                             03299139
                                                                        03299239
                                                                        03299339
DSIMonitorOldGlobal: Procedure Expose AOREPID AOTEXT AOSYSID Src.       03299439
                                                                        03299539
   Parse Arg OldGlobal                                                  03299639
                                                                        03299739
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                03299839
                         Else Parse Var AOTEXT msgid .                  03299939
   Select                                                               03300039
      When msgid = 'IAT0900' Then Do                                    03301139
         "WTO 'No global devices to switch'"                            03301239
         "OPER '*S,DSI'"                                                03301339
         End                                                            03301439
/*    When msgid = 'IAT0905' Then Do                                    03301548
         "OPER '*S,"OldGlobal",FLUSH'"                                  03301639
         "TRAP DEL("Src.TrapId"DSI*)"                                   03301739
         End */                                                         03301848
      Otherwise                                                         03302339
      End                                                               03302439
   Return 0                                                             03302539
                                                                        03302642
                                                                        03302742
LimitExceeded: Procedure Expose Src. AOTEXT AOSID AOJNAME AOASID        03302842
                                                                        03302942
/*                                                                      03303042
    IAT1600 JOB PCICS3   (JOB03513) LINES EXCEEDED BY 110,000           03303142
    IAT1600 JOB PCICS3   (JOB03513) BYTES EXCEEDED BY 42,000K           03303242
*/                                                                      03303342
                                                                        03303442
   If AOJNAME = 'JES3' Then Exit                                        03303542
                                                                        03303642
   Parse Var AOTEXT . . JobName JobNr 'LINES EXCEEDED BY' JobLines .    03303742
                                                                        03303842
   JobName = strip(JobName)                                             03303942
   JobNr = strip(JobNr)                                                 03304042
   Select                                                               03304142
      When JobName = 'DFHSM' Then MaxLines = '20,000,000'               03304242
      When substr(JobName,1,5) = 'PCICS' Then Return                    03304342
      Otherwise                                                         03304442
      MaxLines = '3,000,000'                                            03304542
      End                                                               03304642
                                                                        03304742
   limit = nstr2d(MaxLines)                                             03304842
   JobLines = nstr2d(JobLines)                                          03304942
                                                                        03305042
   If limit <= JobLines Then Do                                         03306242
      Call INFO "Exec" Src.Exec ":" JobName JobNr "exceeds output limit"03306342
      Call ZCANCEL JobName                                              03306442
      End                                                               03306542
   Else Do                                                              03306642
      Call INFO "Exec" Src.Exec ":" JobName JobNr "output limit set to",03306742
                MaxLines "Lines"                                        03306842
                                                                        03306942
      "TRAP ADD("Src.TrapId"&AOMATNUM.IAT1600)",                        03307042
       "WTO('IAT1600 JOB" JobName JobNr "LINES EXCEEDED BY",            03307142
             MaxLines"')",                                              03307242
       "ACTION('OPER ''C &AOJNAME,A="d2x(AOASID,4)"  issued by AOM''')",03307342
       "LOG",                                                           03307442
       "ENABLE"                                                         03307542
                                                                        03307642
      "TRAP ADD("Src.TrapId"&AOMATNUM.IEF404I)",                        03307742
       "WTO('IEF404I *')",                                              03307842
       "ASID(&AOASID)",                                                 03307942
       "JOBNAME(&AOJNAME)",                                             03308042
       "JOBTYPE(&AOJTYPE)",                                             03308142
       "ACTION('TRAP DEL("Src.TrapId"&AOMATNUM*)')",                    03308242
       "LOG",                                                           03308342
       "ENABLE"                                                         03308442
                                                                        03308542
      "TRAP ADD("Src.TrapId"&AOMATNUM.IEF450I)",                        03308642
       "WTO('IEF450I *')",                                              03308742
       "ASID(&AOASID)",                                                 03308842
       "JOBNAME(&AOJNAME)",                                             03308942
       "JOBTYPE(&AOJTYPE)",                                             03309042
       "ACTION('TRAP DEL("Src.TrapId"&AOMATNUM*)')",                    03309142
       "LOG",                                                           03309242
       "ENABLE"                                                         03309342
                                                                        03309442
      End                                                               03309542
                                                                        03309642
   Return                                                               03309742
                                                                        03309842
                                                                        03309942
                                                                        03310042
                                                                        03310142
JES3SpoolFull: Procedure Expose aotext aosid gcrc                       03310242
                                                                        03310342
/*                                                                      03310442
    *IAT1017 SPOOL PARTITION JES3PART HAS LESS THAN 20% SPACE REMAINING.03310542
             JOB SELECTION HAS                                          03310642
    *IAT1017 BEEN SUSPENDED                                             03310742
*/                                                                      03310842
                                                                        03310942
   Parse Arg age                                                        03311042
   If age = '' Then Do                                                  03311142
      Select                                                            03311242
         When gcrc = 'P1' Then age = '10D'                              03311346
         When gcrc = 'T1' Then age = '21D'                              03311445
         When gcrc = 'R3' Then age = '7D'                               03311542
         Otherwise age = '3D'                                           03311642
         End                                                            03311742
      End                                                               03311842
                                                                        03311942
   Call JES3SpoolStatus                                                 03312042
   "OPER '"gcrc"F,U,Q=WTR,N=ALL,C,AGE="AGE"'"                           03312142
   "OPER '"gcrc"F,U,Q=HOLD,N=ALL,C,AGE="AGE"'"                          03312242
                                                                        03312342
   Return                                                               03312442
                                                                        03312542
                                                                        03312642
JES3SpoolStatus: Procedure Expose aotext aosid gcrc                     03312742
                                                                        03312842
   "OPER '"gcrc"I,Q,SP=ALL,DD'"                                         03312942
   "OPER '"gcrc"I,Q,SP=ALL,U'"                                          03313042
                                                                        03313142
   Return                                                               03313242
                                                                        03313342
                                                                        03313442
nstr2d: Procedure                                                       03313544
                                                                        03313644
   Parse Arg nstr                                                       03313744
                                                                        03313844
   If right(nstr,1) = 'K' Then Do                                       03313944
      m = 1000                                                          03314044
      nrst = left(nrst,length(nrst)-1)                                  03314144
      End                                                               03314244
   Else m = 1                                                           03314344
   d = space(translate(nstr,,','),0) * m                                03314444
   Return d                                                             03314544
                                                                        03314644
                                                                        03314744
/*%INCLUDE AO$ERROR */                                                  03315041
                                                                        03320039
