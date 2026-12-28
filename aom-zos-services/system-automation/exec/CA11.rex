/* Rexx */                                                              00010021
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020021
/*%Copyright All Rights Reserved.  */                                   00030021
/*%Copyright Version 01.25  2005.12.12   13:14:54.463173 */             00030125
/*                                                                      00031023
<help>                                                                  00032023
    CA-11 is an automated rerun and tracking system. It can be          00032123
    used as an effective management tool in a production                00032223
    environment and as an invaluable tool in a test environment.        00032323
    Job Management encompasses two major functions: run handling        00032423
    and job analysis/tracking. CA-11 is designed to perform as a        00032523
    Run Handler, as a Job Analysis and Tracking System, or as a         00032623
    combination of both.                                                00032723
                                                                        00032823
    The Run Handler executes in production runs and handles             00032923
    reruns/restarts. Entire reruns or step restarts are greatly         00033023
    simplified. OS catalog and data set maintenance (which              00033123
    prevents NOT CATLGD 2 situations), GDG bias adjustment, and         00033223
    so forth, are handled automatically. The CA-11 Run Handler          00033323
    operation is based on the Catalog Management Table (CMT).           00033423
                                                                        00033523
    The Tracking System captures job execution data permitting          00033623
    you to analyze the impact of reruns on personnel and                00033723
    resources. Through realtime online inquiries or batch               00033823
    reports, details of production runs and all associated Job          00033923
    Execution History File (JEHF).                                      00034023
                                                                        00034123
    The Online System is a basic tool used with the Run Handler         00034223
    and the Tracking System. It facilitates the Tracking System         00034323
    and is useful in production control.                                00034423
                                                                        00034523
</help>                                                                 00034623
                                                                        00034725
- When installing CA-11, there are two main options  :                  00034825
  1) If we want that every jobs entering the system to be hanled by     00034925
     CA-11 with the U11RMS step being automatically inserted by the     00035025
     IEFUJV exit then, to make sure every jobs will be tracked by CA-11 00035225
     we recommend to start CA-11 at an early step during the IPL (Before00035325
     JES2) therefore the  "S CA11,SUB=MSTR"                             00035425
                                                                        00035625
  2) If we have a CA scheduling product such as CA-7 then there is      00035725
     an interface with CA-11 that allow you to tell CA-7 to             00035825
     automatically insert the CA-11 RMS step at the submission time so  00035925
     it means in such a case that only CA-7 submitted jobs will be      00036025
     handled by CA-11. In such a case CA-11 does not need to be started 00036225
     before JES2 (but just before CA-7) .                               00036325
                                                                        00036525
*/                                                                      00036623
                                                                        00037023
/*%INCLUDE AO$EXC */                                                    00050021
/*%INCLUDE AO$TRACE */                                                  00060021
/*%INCLUDE AO$ARG */                                                    00070021
                                                                        00080021
Parse Upper Var Arg arg1 arg2 .                                         00090021
                                                                        00100021
If arg2 = '.' Then arg2 = ''                                            00110021
activity = space(arg1 arg2)                                             00120021
                                                                        00130021
Call SYSVGET 'AOSYSID'                                                  00140021
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00150021
                                                                        00160021
crc = "="                                                               00170021
                                                                        00180021
/*                                                                      00181025
If AOSYSID = "SY3" Then subsys = 'JES3'                                 00190021
                   Else subsys = 'MSTR'                                 00200025
*/                                                                      00201025
                                                                        00210021
If AOTTYPE = 'WTO' Then Do                                              00220021
                                                                        00230021
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00240021
   enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 30)      00250021
                                                                        00260021
   RC = SHARVGET("SYSTEM","AOM."Src.Exec".STOP.")                       00270021
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00280021
                         Else Parse Var AOTEXT msgid .                  00290021
                                                                        00300021
   Select                                                               00310021
      When msgid = 'U11D-6000-5' Then Call CheckActiveApplications      00320021
      When msgid = 'U11D-6000-6' Then Call ReplyToCA11                  00330021
      Otherwise                                                         00340021
      End                                                               00350021
   End                                                                  00360021
                                                                        00370021
If AOTTYPE = 'CMD',                                                     00380021
 ! AOTTYPE = 'TOD' Then Do                                              00390021
   Select                                                               00400021
/*%INCLUDE AO$HELP */                                                   00401023
      When activity = 'START' Then Do                                   00410021
/*       "OPER 'S CA11,SUB="subsys"'"*/                                 00420025
         "OPER 'S CA11'"                                                00421025
         End                                                            00430021
                                                                        00440021
      When activity = '' Then Do                                        00450021
/*                                                                      00460021
      =dis loc,cmt                                                      00470021
      =DIS LOC,CMT                                                      00480021
     00000090  U11D-6415-1  DBAS CMT TASK LOCKS DISPLAY    02.324       00490021
16.12.00  IPO2 057                                                      00500021
 057 00000090              ======== INTRA-CPU LOCK HOLDER =========     00510021
 057 00000090  TYPE  QLN   ASID JOBNAME  PROCSTEP STEP     RB           00520021
 057 00000090  ----  ---   ---- -------- -------- -------- --------     00530021
 057 00000090   NM         NOT HELD                                     00540021
 057 00000090   DI         NOT HELD                                     00550021
 057 00000090   HS         NOT HELD                                     00560021
 057 00000090   CP         NOT HELD                                     00570021
 057 00000090   CR         NOT HELD                                     00580021
 057 00000090   RS         NOT HELD                                     00590021
 057 00000090                                                           00600021
 057 00000090              ======== INTER-CPU LOCK HOLDER =========     00610021
 057 00000090  TYPE        CPUID                                        00620021
 057 00000090  ----        -----                                        00630021
 057 00000090   NM         NOT HELD                                     00640021
 057 00000090   DI         IPO3                                         00650021
 057 00000090   HS         NOT HELD                                     00660021
      =cpufail cpuid=ipo3,all                                           00670021
*/                                                                      00680021
         End                                                            00690021
                                                                        00700021
      When activity = 'STOP' Then Do                                    00710021
         RC = SHARVDEL("SYSTEM", "AOM.CA11.STOP.")                      00720021
         "TRAP DEL("Src.Exec"STOP*)"                                    00730021
/*                                                                      00740021
 =SHUTDOWN ALL                                                          00750021
*10 U11D-0450-1  VERIFY CA-11 DBAS SHUTDOWN (Y/N)                       00760021
 R 10,Y                                                                 00770021
 IEE600I REPLY TO 10 IS;Y                                               00780021
 U11D-0450-5  JEHF TASK SHUTDOWN REQUESTED                              00790021
 U11D-7000-3  JEHF TASK SHUTDOWN COMPLETE                               00800021
 U11D-0450-5  CMT  TASK SHUTDOWN REQUESTED                              00810021
 U11D-6000-3  CMT TASK SHUTDOWN PENDING                                 00820021
 U11D-6000-5  THESE CMT APPLICATIONS STILL ACTIVE: 179                  00830021
                                ASID:0066  JOBNAME:R3Y1ICL1  RB:IEESB60500840021
                                ASID:00A0  JOBNAME:R3X1ICLA  RB:IEESB60500850021
                                ASID:0089  JOBNAME:R3X1ICL1  RB:IEESB60500860021
                                ASID:0082  JOBNAME:R3Y1ICLA  RB:IEESB60500870021
*11 U11D-6000-6  REPLY 'C' TO CONTINUE, OR 'F' TO FORCE CMT TASK        00880021
SHUTDOWN                                                                00890021
*/                                                                      00900021
         "TRAP ADD("Src.Exec"STOPU11D60005)",                           00910021
             "WTO('U11D-6000-5 *')",                                    00920021
             "ACTION('EX "Src.Exec"')",                                 00930021
             "LOG",                                                     00940021
             "ENABLE"                                                   00950021
                                                                        00960021
         "TRAP ADD("Src.Exec"STOPU11D60006)",                           00970021
             "WTO('## U11D-6000-6 *')",                                 00980021
             "ACTION('EX "Src.Exec"')",                                 00990021
             "LOG",                                                     01000021
             "ENABLE"                                                   01010021
                                                                        01020021
         "WAIT WTO('* U11D-0450-1  VERIFY CA-11 DBAS SHUTDOWN (Y/N)')", 01030021
              "AFTER('OPER ''"crc"SHUTDOWN ALL''')",                    01040021
              "SYSID('"AOSYSID"')",                                     01050021
              "SECONDS(20)"                                             01060021
         RC=GLBVGET('AOCASE')                                           01070021
         Select                                                         01080021
            When AOCASE=1 Then Do                                       01090021
               replyid = repid('CA11')                                  01100021
               If replyid <> '' Then "OPER 'R "replyid",Y'"             01110021
                  Return 0                                              01120021
               End                                                      01130021
            When AOCASE=11 Then Do   /* time out */                     01140021
               Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"     01150021
               End                                                      01160021
            Otherwise Nop                                               01170021
            End                                                         01180021
         End                                                            01190021
                                                                        01200021
      Otherwise                                                         01210021
   /*%INCLUDE AO$EVENT */                                               01220021
      End                                                               01230021
   End                                                                  01240021
                                                                        01250021
/*%INCLUDE AO$INFO */                                                   01251023
Return                                                                  01260021
                                                                        01270021
                                                                        01280021
CheckActiveApplications:                                                01290021
/*                                                                      01300021
U11D-6000-5  THESE CMT APPLICATIONS STILL ACTIVE: 179                   01310021
                               ASID:0066  JOBNAME:R3Y1ICL1  RB:IEESB605 01320021
                               ASID:00A0  JOBNAME:R3X1ICLA  RB:IEESB605 01330021
                               ASID:0089  JOBNAME:R3X1ICL1  RB:IEESB605 01340021
                               ASID:0082  JOBNAME:R3Y1ICLA  RB:IEESB605 01350021
*/                                                                      01360021
   mlwto = GLBVGET('AOTXT#')                                            01370021
   RC = value("AOM.CA11.STOP.U11D60006", 'F')                           01380021
   If mlwto = 1 Then Do i = 2 To AOTXT#                                 01390021
      Call 'GLBVGET' 'AOTXT'i, 'NOTRUNC'                                01400021
      Parse Value value('AOTXT'i) with . 'ASID:' CMT.Asid ,             01410021
                                         'JOBNAME:' CMT.Jobname .       01420021
      CMT.Asid = strip(CMT.Asid)                                        01430021
      CMT.Jobname = strip(CMT.Jobname)                                  01440021
      ASCB = RxASCB(CMT.Jobname, 'JOB')                                 01450021
      If length(ASCB) > 1 Then Do                                       01460021
         Parse Var ASCB NL 2 ASCB                                       01470021
         Do Until length(ASCB) = 0                                      01480021
            Parse Var ASCB dlm 2 ASCB.JobName,                          01490021
                          (dlm)  ASCB.StepName,                         01500021
                          (dlm)  ASCB.ProcStep,                         01510021
                          (dlm)  ASCB.JobType,                          01520021
                          (dlm)  ASCB.Asid,                             01530021
                          (dlm)  ASCB.aASCB (dlm) . (NL) ASCB           01540024
            If CMT.Asid = ASCB.Asid Then Do                             01550021
               Call PromptForJobCancel CMT.Jobname CMT.Asid             01560021
               If RESULT = 'N' Then Do                                  01570021
                  RC = value("AOM.CA11.STOP.U11D60006", 'C')            01580021
                  Leave i                                               01590021
                  End                                                   01600021
               End                                                      01610021
            End                                                         01620021
         End                                                            01630021
      End                                                               01640021
   RC = SHARVPUT("SYSTEM","AOM.CA11.STOP.")                             01650021
   Return                                                               01660021
                                                                        01670021
                                                                        01680021
ReplyToCA11:                                                            01690021
                                                                        01700021
   RC = SHARVGET("SYSTEM", "AOM.CA11.STOP.U11D60006")                   01710021
   Call GLBVGET 'AOREPID'                                               01720021
   Call ZREPLY AOREPID, value("AOM.CA11.STOP.U11D60006"), 20            01730021
   Return                                                               01740021
                                                                        01750021
                                                                        01760021
PromptForJobCancel:                                                     01770021
                                                                        01780021
   WTOR.status = '?'                                                    01790021
   Seconds = 20                                                         01800021
   Do Until WTOR.status = 'ok'                                          01810021
      "WTOR 'Should Job" CMT.Jobname "be canceled ? ",                  01820021
            "Enter Y/N (Y after "Seconds" secs'",                       01830021
            "ROUT(1)",                                                  01840021
            "DESC(2)",                                                  01850021
            "REPLY(REPLY)",                                             01860021
            "TIMEOUT("Seconds",'Y')"                                    01870021
                                                                        01880021
      Call GLBVGET 'REPLY'                                              01890021
      Upper REPLY                                                       01900021
                                                                        01910021
      REPLY = left(REPLY,1)                                             01920021
                                                                        01930021
      Select                                                            01940021
         When REPLY = 'Y' Then Do                                       01950021
            WTOR.status = 'ok'                                          01960021
            "OPER 'C "strip(CMT.Jobname)",A="CMT.Asid"'"                01970021
            End                                                         01980021
         When REPLY = 'N' Then Do                                       01990021
            WTOR.status = 'ok'                                          02000021
            End                                                         02010021
         Otherwise                                                      02020021
         "WTO 'Invalid Reply'",                                         02030021
              "MSGID(!AOM000I)",                                        02040021
              "ROUT(1)"                                                 02050021
         End                                                            02060021
      End                                                               02070021
   Return REPLY                                                         02080021
                                                                        02090021
                                                                        02100021
/*%INCLUDE AO$ERROR */                                                  02110021
                                                                        02120021
