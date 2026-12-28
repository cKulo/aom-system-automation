/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004001
<help>                                                                  00004128
   This EXEC runs various automation methods.                           00004228
                                                                        00004328
   Available activities                                                 00004531
                                                                        00004628
      START                                                             00004728
      STOP                                                              00005328
                                                                        00005428
</help>                                                                 00005528
*/                                                                      00005601
/*%INCLUDE AO$EXC */                                                    00005700
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009028
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009228
activity = space(arg1 arg2)                                             00009328
                                                                        00009400
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID', 'AOJNAME'                  00009530
                                                                        00009700
If AOTTYPE = 'WTO' Then Do                                              00009828
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009928
                         Else Parse Var AOTEXT msgid .                  00010028
   Select                                                               00010328
      When msgid = 'ARC0380A' Then Call Reply 'WAIT', 180               00010430
      When msgid = 'ARC0381A' Then Call Reply 'WAIT', 180               00010530
      When msgid = 'CBR3006I' Then Call VaryLibraryOnline               00010628
      When msgid = 'IEF302A'  Then Call WtrWaitingToStart               00020128
      When msgid = 'IEF863I'  Then Call WaitingforDataSets              00020328
      When msgid = 'IEC161I'  Then Call VSAMOpenFailed                  00020428
      When msgid = 'IFB080E'  Then Call LogrecDataSetNearFull           00020528
      When msgid = 'IFB081I'  Then Call LogrecDataSetIsFull             00020628
      When msgid = 'O21221'   Then Call O2CIStartEventMgr               00020730
      Otherwise                                                         00021030
      End                                                               00021130
   End                                                                  00022030
                                                                        00026010
If AOTTYPE = 'CMD',                                                     00026128
 ! AOTTYPE = 'TOD' Then Do                                              00026228
   Select                                                               00026328
/*%INCLUDE AO$HELP */                                                   00026428
      When activity = 'START' Then Do                                   00026528
         "TRAP DEL("Src.TrapId"*)"                                      00026625
                                                                        00026710
/*                                                                      00026816
    ARC0380A RECALL WAITING FOR VOLUME volser IN USE BY HOST procid,    00026930
    FUNCTION function. REPLY WAIT, CANCEL, OR MOUNT                     00027030
*/                                                                      00027216
         "TRAP ADD("Src.TrapId"ARC0380A)",                              00027330
          "WTO('## ARC0380A *')",                                       00027430
          "ACTION('EX "Src.Exec"')",                                    00027516
          "LOG",                                                        00027616
          "ENABLE"                                                      00027716
/*                                                                      00027830
    ARC0381A ALLOCATION REQUEST FAILED FOR volser FOR {MIGRATION |      00027930
       RECALL | BACKUP | RECOVER | CDSBACKUP | RECYCLE | DUMP | AUDIT | 00028030
       TAPECOPY | UNKNOWN} REPLY WAIT OR CANCEL                         00028230
*/                                                                      00028630
         "TRAP ADD("Src.TrapId"ARC0381A)",                              00028730
          "WTO('## ARC0381A *')",                                       00028830
          "ACTION('EX "Src.Exec"')",                                    00028930
          "LOG",                                                        00029030
          "ENABLE"                                                      00029130
/*                                                                      00029230
    CBR3006I Library ATLA With Library ID 10632 unknown in              00029330
             I/O configuration.                                         00029430
*/                                                                      00029530
         "TRAP ADD("Src.TrapId"CBR3006I)",                              00029630
          "WTO('CBR3006I *')",                                          00029730
          "ACTION('EX "Src.Exec"')",                                    00029830
          "LOG",                                                        00029930
          "ENABLE"                                                      00030030
/*                                                                      00030130
    ## IEF302A dev WTR WAITING TO START aaaaaaaa FOR JOBID j            00030230
*/                                                                      00030330
         "TRAP ADD("Src.TrapId"IEF302A)",                               00030430
          "WTO('## IEF302A *')",                                        00030530
          "ACTION('EX "Src.Exec"')",                                    00030630
          "LOG",                                                        00030730
          "ENABLE"                                                      00030830
/*                                                                      00030930
    IEF861I FOLLOWING RESERVED DATA SET NAMES UNAVAILABLE TO jjobname   00031030
    IEF863I DSN=dsname jjobname                                         00031130
*/                                                                      00031230
         "TRAP ADD("Src.TrapId"IEF863I)",                               00031330
          "WTO('IEF863I *')",                                           00031430
          "ACTION('EX "Src.Exec"')",                                    00031530
          "LOG",                                                        00031630
          "ENABLE"                                                      00031730
/*                                                                      00031830
    IEC161I 052(013)-084,D201072,STEP1,D2F100U,,,PD20.D2F100C,          00031930
*/                                                                      00032030
         "TRAP ADD("Src.TrapId"IEC161I052)",                            00032130
          "WTO('IEC161I 052*')",                                        00032230
          "ACTION('EX "Src.Exec"')",                                    00032330
          "LOG",                                                        00032430
          "ENABLE"                                                      00032530
/*                                                                      00032630
    IFB080E LOGREC DATA SET NEAR FULL, DSN=dsn                          00032730
*/                                                                      00032830
         "TRAP ADD("Src.TrapId"IFB080E)",                               00032930
          "WTO('IFB080E *')",                                           00033030
          "ACTION('EX "Src.Exec"')",                                    00033130
          "LOG",                                                        00033230
          "ENABLE"                                                      00033330
/*                                                                      00033430
    IFB081I LOGREC DATA SET IS FULL,hh.mm.ss, DSN=dsn                   00033530
*/                                                                      00033630
         "TRAP ADD("Src.TrapId"IFB081I)",                               00034025
          "WTO('IFB081I *')",                                           00034110
          "ACTION('EX "Src.Exec"')",                                    00034210
          "LOG",                                                        00034310
          "ENABLE"                                                      00034410
                                                                        00034510
/*                                                                      00034630
    O21221 OMEGAMON/DB2 MESSAGE SUBSYSTEM IS SUCCESSFULLY INITIALIZED   00034730
    (INITSS)                                                            00034830
*/                                                                      00034930
         "TRAP ADD("Src.TrapId"O21221)",                                00035030
          "WTO('O21221 OMEGAMON/DB2 MESSAGE SUBSYSTEM *')",             00035130
          "ACTION('EX "Src.Exec"')",                                    00035230
          "LOG",                                                        00035330
          "ENABLE"                                                      00035430
                                                                        00035530
         End                                                            00035630
                                                                        00035730
      When activity = 'STOP' Then Do                                    00035830
         "TRAP DEL("Src.TrapId"*)"                                      00035930
         End                                                            00036030
                                                                        00036130
      Otherwise                                                         00036230
      End                                                               00036330
   End                                                                  00036430
                                                                        00036530
/*%INCLUDE AO$INFO */                                                   00036630
Return                                                                  00036730
                                                                        00036830
                                                                        00036930
                                                                        00037030
WtrWaitingToStart: Procedure                                            00040828
                                                                        00040913
/*                                                                      00041013
   70 IEF302A WTR WAITING TO START ZDCS FOR JOBID JOB09024              00041113
*/                                                                      00041213
                                                                        00041313
   Call GLBVGET 'AOJNAME', 'AOTEXT', 'AOREPID'                          00041428
   If aojname = 'LPDXWTR' Then Do                                       00041528
      Parse Var AOTEXT replyid . . . . . wtr .                          00041628
      Select                                                            00041728
         When wtr = 'ENDUSR'  Then rsp = 'U'                            00041828
         When wtr = 'FLTOPER' Then rsp = 'U'                            00041928
         When wtr = 'INFOSYD' Then rsp = 'U'                            00042028
         When wtr = 'LPDXWTR' Then rsp = 'U'                            00042128
         When wtr = 'OPPLAN'  Then rsp = 'U'                            00042228
         When wtr = 'PROGSTD' Then rsp = 'U'                            00042328
         When wtr = 'REVACCT' Then rsp = 'U'                            00042428
         When wtr = 'SYSADM'  Then rsp = 'U'                            00042528
         When wtr = 'TECHNIK' Then rsp = 'U'                            00042628
         When wtr = 'APD1'    Then rsp = 'U'                            00042728
         When wtr = 'APD2'    Then rsp = 'U'                            00042828
         When wtr = 'ZDCS'    Then rsp = 'U'                            00042928
         When wtr = 'ITSOC'   Then rsp = 'U'                            00043032
         Otherwise rsp = 'N'                                            00043128
         End                                                            00043228
                                                                        00043313
      "OPER 'R "replyid","rsp"'"                                        00043413
                                                                        00043513
      If rsp = 'N' Then Do                                              00043628
         Queue "++" Src.Exec": Undefined writer "wtr" not allowed"      00043728
         End                                                            00043828
      End                                                               00043928
   Return                                                               00044028
                                                                        00044113
                                                                        00044213
WaitingForDataSets: Procedure                                           00044328
                                                                        00044413
/*                                                                      00044513
     IEF861I FOLLOWING RESERVED DATA SET NAMES UNAVAILABLE TO jobname   00044613
     IEF863I DSN = dsname jobname                                       00044713
     IEF099I JOB jobname WAITING FOR DATA SETS                          00044813
                                                                        00044933
     IEF861I FOLLOWING RESERVED DATA SET NAMES UNAVAILABLE TO B48835AB  00045034
     IEF863I DSN = AOM.LIB.EXEC B48835AB RC = 04                        00046034
     D GRS,RES=(*,AOM.LIB.EXEC)                                         00046134
    *IEF099I JOB B48835AB WAITING FOR DATA SETS                         00046234
     ISG343I 11.08.32 GRS STATUS 397                                    00046334
     S=SYSTEMS SYSDSN   AOM.LIB.EXEC                                    00046434
     SYSNAME        JOBNAME         ASID     TCBADDR   EXC/SHR    STATUS00046534
     SY4       AOMD               006E       009FFB00   SHARE      OWN  00046634
     SY2       AOMB               001B       00AFD0C8   SHARE      OWN  00046734
     SY2       B48835A            00D6       00AFD0C8   SHARE      OWN  00046834
     SY3       AOMC               001B       00AFD0C8   SHARE      OWN  00046934
     SY2       B48835AB           005A       00AFF530 EXCLUSIVE    WAIT 00047034
                                                                        00047134
*/                                                                      00049234
                                                                        00049334
   Call GLBVGET 'AOTEXT'                                                00049434
                                                                        00049534
   Parse Var AOTEXT 'DSN = ' dsname jobname .                           00049634
   "OPER 'D GRS,RES=(*,"dsname")'"                                      00049734
   Return                                                               00049834
                                                                        00049934
   RC = REDIRECT("line.", "*")                                          00050034
   "OPER 'D GRS,RES=(*,"dsname")' RESP"                                 00050134
   RC = REDIRECT("OFF")                                                 00050234
                                                                        00050334
   Do i = 1 to line.0                                                   00050434
      If pos('SERVER',line.i) > 0 Then Do                               00050534
         line = space(line.i)                                           00050634
         Parse Var line . . . . . . . . token .                         00050734
         "OPER '"crc" CANCEL THREAD("token")'"                          00050834
         End                                                            00050934
      End                                                               00051034
   Return                                                               00051134
                                                                        00051234
                                                                        00051334
VSAMOpenFailed: Procedure                                               00051434
                                                                        00051534
/*                                                                      00051634
     IEC161I 052(013)-084,D201072,STEP1,D2F100U,,,PD20.D2F100C,         00051734
                                                                        00051834
     IEC161I 052(011)-084,B23805C,IKJSM   IKJSM,MX434050,,,             00051934
     IEC161I CANDLE.AO.õSY11.RKOGCKP,CANDLE.AO.õSY11.RKOGCKP.D,         00052034
     IEC161I USER.USECAT.SYS                                            00052134
*/                                                                      00052234
                                                                        00052334
   Call GLBVGET 'AOTEXT'                                                00052434
                                                                        00052534
   Parse Var AOTEXT rcode ',' job ',' step ',' ddn ',',                 00052634
                    dev ',' ser ',' cluster ','                         00052734
   If cluster >< '' Then,                                               00052834
   "OPER 'D GRS,RES=(*,"cluster")'"                                     00052934
   Return                                                               00053034
                                                                        00053134
                                                                        00053234
LogrecDataSetNearFull: Procedure                                        00053334
                                                                        00053434
/*                                                                      00053534
     *SY1= MSTRJCL  IFB080E LOGREC DATA SET NEAR FULL,                  00053634
     *SY1= MSTRJCL          DSN=SYS1.SY1.LOGREC                         00053734
*/                                                                      00053834
                                                                        00053934
   "OPER 'S LOGRECAC'"                                                  00054034
                                                                        00054134
   Return                                                               00054234
                                                                        00054334
                                                                        00054434
LogrecDataSetIsFull: Procedure Expose Src.                              00054534
                                                                        00054634
/*                                                                      00054734
     IFB081I LOGREC DATA SET IS FULL,06.06.29,                          00054834
             DSN=SYS1.SY1.LOGREC                                        00054934
*/                                                                      00055034
                                                                        00055134
   Call GLBVGET 'AOTRAP'                                                00055234
                                                                        00055334
   "TRAP DISABLE("AOTRAP") WTO"                                         00055434
                                                                        00055534
   "WAIT WTO('IEF404I LOGRECAC - ENDED *',",                            00055634
            "'IEF453I LOGRECAC - JOB FAILED *')",                       00055734
        "AFTER('OPER ''S LOGRECAC''')",                                 00055834
        "SECONDS(300)"                                                  00055934
                                                                        00056034
   RC=GLBVGET('AOCASE')                                                 00056134
   Select                                                               00056234
      When AOCASE = 1 Then Do                                           00056334
         "TRAP ENABLE("AOTRAP") WTO"                                    00056434
         End                                                            00056534
      When AOCASE = 2 Then Do                                           00056634
         Queue "++" Src.Exec": LOGRECAC has failed"                     00056734
         End                                                            00056834
      When AOCASE = 11 Then Do   /* time out */                         00056934
         Queue "++" Src.Exec": LOGRECAC has timed out"                  00057034
         "TRAP ADD TOD("ZSECONDS(600)")",                               00057134
              "ACTION('TRAP ENABLE("AOTRAP") WTO')"                     00057234
         End                                                            00057334
      Otherwise Nop                                                     00057434
      End                                                               00057534
   Return                                                               00057634
                                                                        00057734
                                                                        00057834
VaryLibraryOnline: Procedure                                            00057934
                                                                        00058034
/*                                                                      00058134
CBR3006I Library ATLA With Library ID 10632 unknown in                  00058234
         I/O configuration.                                             00058334
*/                                                                      00058434
   Call GLBVGET 'AOTEXT'                                                00058534
   Parse Upper Var AOTEXT . 'LIBRARY' library .                         00058634
                                                                        00058734
   Select                                                               00058834
      When library = 'ATLA'  Then Do                                    00058934
         Call VaryDeviceOnline 840                                      00059034
         Call VaryDeviceOnline 850                                      00059134
         End                                                            00059234
      When library = 'ATLB'  Then Do                                    00059334
         Call VaryDeviceOnline 940                                      00059434
         Call VaryDeviceOnline 950                                      00059534
         End                                                            00059634
      When library = 'MVTSA' Then Do                                    00059734
         Call VaryDeviceOnline 860                                      00059834
         Call VaryDeviceOnline 870                                      00059934
         End                                                            00060034
      When library = 'MVTSB' Then Do                                    00060134
         Call VaryDeviceOnline 960                                      00060234
         Call VaryDeviceOnline 970                                      00060334
         End                                                            00060434
      Otherwise                                                         00060534
         Return 8                                                       00060634
      End                                                               00060734
                                                                        00060834
   Call VarySMSLibraryOnline library                                    00060934
   "OPER 'D SMS,LIBRARY("library"),DETAIL'"                             00061034
                                                                        00061134
   Return                                                               00061234
                                                                        00061334
                                                                        00061434
VaryDeviceOnline: Procedure                                             00061534
   Parse Upper Arg device                                               00061634
   device = right(device,4,'0')                                         00061734
   "WAIT WTO('IEE302I "device" ONLINE*')",                              00061834
        "AFTER('OPER ''V ("device"),ONLINE''')",                        00061934
        "SYSID("aosysid")",                                             00062034
        "SECONDS(10)"                                                   00062134
   Return                                                               00062234
                                                                        00062334
VarySMSLibraryOnline: Procedure                                         00062434
   Parse Upper Arg library                                              00062534
   library = left(library,4,'0')                                        00062634
   "WAIT WTO('CBR3004I Library "library" now online.')",                00062734
        "AFTER('OPER ''V SMS,LIBRARY("library"),ONLINE''')",            00062834
        "SYSID("aosysid")",                                             00062934
        "SECONDS(60)"                                                   00063034
   Return                                                               00063134
                                                                        00063234
                                                                        00063334
O2CIStartEventMgr: Procedure expose AOJNAME                             00063434
                                                                        00063534
   Call SYSVGET 'AOSMFID'                                               00063634
                                                                        00063734
   cmd = "F "jobstep(AOJNAME)",EXEC "strip(AOSMFID)                     00063834
                                                                        00063934
   If active('DSNAMSTR') = 1 Then "OPER '"cmd"DSNA'"                    00064034
   If active('DSNBMSTR') = 1 Then "OPER '"cmd"DSNB'"                    00064134
   If active('DSNCMSTR') = 1 Then "OPER '"cmd"DSNC'"                    00064234
                                                                        00064334
   Return                                                               00064434
                                                                        00064534
                                                                        00064634
Reply: Procedure                                                        00064734
                                                                        00064834
   Parse Arg Reply, Delay                                               00064934
                                                                        00065034
   Call GLBVGET 'AOREPID'                                               00065134
   Call ZREPLY AOREPID, Reply, Delay                                    00065234
   Return                                                               00065334
                                                                        00065434
                                                                        00065534
/*%INCLUDE AO$ERROR */                                                  00066034
                                                                        00070009
