*ASM XOPTS(CICS,NOPROLOG,NOEPILOG)                                      00010001
AOMEXCI  AMODE 31                                                       00020019
AOMEXCI  RMODE ANY                                                      00021019
AOMEXCI  DFHEIENT CODEREG=R12,DATAREG=R11,EIBREG=R10                    00022019
         CLC   EIBCALEN,=H'0'      CALLED WITH COMMAREA ?               00030001
         BE    ERROR               NO - ERROR                           00040001
         CLC   EIBCALEN,=H'42'     MINIMUM LENGTH COMMAREA ?            00050001
         BL    ERROR               NO - ERROR                           00060001
*                                                                       00070001
         EXEC CICS HANDLE CONDITION                                    *00080001
                          NOTAUTH(NOTAUTH)                             *00090001
                          ERROR(ERROR)                                  00100001
*                                                                       00110001
         EXEC  CICS ADDRESS COMMAREA(R6)                                00120001
         USING COMMAREA,R6                                              00130001
*                                                                       00140001
         EXEC  CICS QUERY SECURITY LOG RESTYPE('TRANSATTACH')          *00150001
                    RESID(EIBTRNID) READ(SECSTAT)                       00160001
         CLC   SECSTAT,DFHVALUE(READABLE)                               00170001
         BNE   ERROR                                                    00180001
*                                                                       00190001
*        EXEC  CICS QUERY SECURITY NOLOG READ(READSTAT)                 00200001
*                   RESTYPE('TRANSACTION') RESID(EIBTRNID)              00210001
                                                                        00220001
         LA    14,CMD                                                   00230001
         LA    15,1022                                                  00240001
         LA    0,COMMCMD                                                00250001
         LH    1,COMMCMDL                                               00260001
         STH   1,CMDL                                                   00270001
         ICM   1,B'1000',=X'40'    SET PADDING CHAR                     00280001
         MVCL  14,0                COPY COMMAND STRING                  00290001
*                                                                       00300005
         LA    15,CMD                                                   00310001
         ST    15,PARM+0           SET ADDRESS OF CMD IN SOURCE FORM    00320001
*                                                                       00330001
         LA    15,CMDL                                                  00340001
         ST    15,PARM+4           SET ADDRESS OF INPUT LENGTH FIELD    00350001
*                                                                       00360001
         MVI   FLGS,X'00'          DO NOT DISPLAY OUTPUT ON TERMINAL    00370001
         LA    15,FLGS                                                  00380001
         ST    15,PARM+8                                                00390001
*                                                                       00400001
         LA    15,COMMAREA         SET ADDRESS OF OUTPUT AREA           00410001
         ST    15,PARM+12                                               00420001
*                                                                       00430001
         LH    15,EIBCALEN                                              00440001
         STH   15,OUTL                                                  00450001
         LA    15,OUTL                                                  00460001
         ST    15,PARM+16          SET ADDRESS OF OUTPUT LENGTH FIELD   00470001
*                                                                       00480001
         MVI   LOG,C' '                                                 00490001
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00500001
         MVC   LOG(L'LOGHDR),LOGHDR                                     00510001
         EXEC CICS ASKTIME ABSTIME(ABSTIME)                             00520001
         EXEC CICS FORMATTIME ABSTIME(ABSTIME)                         *00530001
                   DDMMYYYY(LOG+12) DATESEP('.')                       *00540001
                   TIME(LOG+23) TIMESEP(':')                            00550001
         MVC   LOG+61(8),COMMJOBN                                       00560001
         MVC   LOG+70(8),COMMPSTN                                       00570001
         MVC   LOG+79(8),COMMJSTN                                       00580001
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00590001
*                                                                       00600001
         MVI   LOG,C' '                                                 00610001
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00620001
         MVC   LOG+2(L'LOG-2),CMD                                       00630005
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00640001
*                                                                       00650001
CEMT     CLC   =C'CEMT',CMD                                             00660001
         BNE   CEDA                                                     00670003
         MVC   CSPROG,=CL8'DFHEMTA'                                     00680001
         B     LINK2                                                    00690001
*                                                                       00700001
CEDA     CLC   =C'CEDA',CMD                                             00710001
         BNE   APPL                                                     00720004
         MVC   CSPROG,=CL8'DFHEDAP'                                     00730001
         B     LINK2                                                    00740001
*                                                                       00750005
APPL     CLC   =C'APPL',CMD                                             00760005
         BNE   U7SVC                                                    00760117
         L     4,CVTPTR               A(CVT)                            00760207
         USING CVT,4                                                    00760307
         MVC   #SYSNM,CVTSNAME                                          00760407
         L     14,CVTSMCA              A(SMCA)                          00760507
         LTR   14,14                                                    00760607
         BNZ   APPL010                                                  00760707
         MVI   #SMFID,C' '                                              00760807
         MVC   #SMFID+1(L'#SMFID-1),#SMFID                              00760907
         B     APPL020                                                  00761007
APPL010  DS    0H                                                       00761107
         USING SMCABASE,14                                              00761207
         MVC   #SMFID,SMCASID          A(SMFID)                         00761307
         DROP  14                                                       00761407
APPL020  DS    0H                                                       00761507
*        L     14,CVTTCBP               A(TCB WORDS)                    00761707
*        L     14,12(14)                 A(CURRENT ASCB)                00761807
*        USING ASCB,14                                                  00761907
         EXEC  CICS ASSIGN APPLID(#APPLID)                             *00762107
                           SYSID(#SYSID)                                00762207
         EXEC  CICS INQUIRE SYSTEM                                     *00763007
                    CICSTSLEVEL(#TSLVL)                                *00764007
                    JOBNAME(#JOBNM)                                    *00765007
                    OSLEVEL(#OSLVL)                                     00766007
         LA    14,#CLN                                                  00767011
         STH   14,#CL                                                   00768011
         B     RETURN                                                   00770010
*                                                                       00780001
U7SVC    CLC   =C'U7SVC',CMD                                            00790115
         BNE   BADTRAN                                                  00790215
         MVI   CMD,C' '                                                 00790315
         MVC   CMD+1(4),CMD                                             00790415
         LA    R0,100              Reset Length to Max                  00790518
         STH   R0,CMD                                                   00790618
         LA    R1,PARM                                                  00791321
         LINK  EP=U7SVC,ERRET=NOU7SVC                                   00791421
         B     RETURN                                                   00791521
NOU7SVC  DS    0H                                                       00791621
         MVI   LOG,C' '                                                 00791721
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00791821
         MVC   LOG+2(L'U7MSG),U7MSG                                     00791921
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00792021
         B     ERROR                                                    00792121
*                                                                       00792221
BADTRAN  DS    0H                                                       00793015
         MVI   LOG,C' '                                                 00800004
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00810004
         MVC   LOG+2(L'BADMSG),BADMSG                                   00820004
         MVC   LOG+2+12(4),CMD                                          00830004
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00840004
         B     ERROR                                                    00850004
*                                                                       00860004
LINK2    EXEC  CICS LINK PROGRAM(CSPROG) COMMAREA(PARM)                 00870004
*                                                                       00880004
TRSTAGE  MVI   LOG,C' '                                                 00890013
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00900004
         MVC   LOG+2(L'TRHDR),TRHDR                                     00910004
         MVC   LOG+2(4),CMD                                             00920004
         LA    9,COMMAREA          A(COMMAREA)                          00930004
         LH    14,2(9)             get number of messages from TR       00940004
         CVD   14,D                CONVERT CODE                         00950004
         OI    D+7,X'0F'                                                00960004
         UNPK  LOG+24(5),D+5(3)                                         00970004
         LH    5,4(9)              get highestmessage severity          00980014
         CVD   5,D                 CONVERT CODE                         00990014
         OI    D+7,X'0F'                                                01000004
         UNPK  LOG+52(3),D+6(2)                                         01010004
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       01020004
*                                                                       01030004
         LA    7,6(9)              point to TR Messages                 01040004
         LH    8,0(9)              GET TOTAL LENGTH OF SF               01050004
         SH    8,=H'6'             is now zero ?                        01060004
         BZ    NOMORETR            yes ... no message to print          01070004
         LA    7,1(7)              point after NL                       01080004
         BCTR  8,0                 adjust length                        01090004
NEXTTRM  DS    0H                                                       01100004
         LR    3,7                 point to next message                01110004
NEXTTRB  DS    0H                                                       01120004
         CLI   0(3),X'15'                                               01130004
         BE    TRMSG                                                    01140004
         LA    3,1(3)                                                   01150004
         BCT   8,NEXTTRB                                                01160004
TRMSG    DS    0H                                                       01170004
         LA    0,LOG+2                                                  01180004
         LA    1,L'LOG-2                                                01190004
         LR    2,7                                                      01200004
         LR    7,3                 save pointer to next message         01210004
         SR    3,2                 get length of current message        01220004
*        BCTR  3,0                                                      01230004
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     01240004
         MVCL  0,2                                                      01250004
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       01260004
         LTR   8,8                                                      01270004
         BZ    NOMORETR                                                 01280004
         LA    7,1(7)              jump over NL (or end of message)     01290004
         BCT   8,NEXTTRM           adjust length                        01300004
NOMORETR DS    0H                                                       01310004
*                                                                       01320004
         CH    5,=H'12'            CEDA: 0,4 CONTINUE TO EXECUTION      01321014
         BNL   NOMOREEX            CEMT: 0,4,8 CONTINUE TO EXECUTION    01322013
         CLC   =C'CEMT',CMD                                             01330013
         BE    EXSTAGE                                                  01331013
         CH    5,=H'8'                                                  01332014
         BNL   NOMOREEX                                                 01333013
EXSTAGE  LH    14,0(9)             get length of SF from TR             01340013
         LA    9,0(14,9)           point to SF from EX                  01350004
         MVI   LOG,C' '                                                 01360004
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       01370004
         MVC   LOG+2(L'EXHDR),EXHDR                                     01380004
         MVC   LOG+2(4),CMD                                             01390004
         LH    14,2(9)             get number of resource from EX       01400004
         CVD   14,D                CONVERT CODE                         01410004
         OI    D+7,X'0F'                                                01420004
         UNPK  LOG+24(5),D+5(3)                                         01430004
         LH    14,4(9)             get code for last response           01440004
         CVD   14,D                CONVERT CODE                         01450004
         OI    D+7,X'0F'                                                01460004
         UNPK  LOG+52(3),D+6(2)                                         01470004
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       01480004
*                                                                       01490004
         LA    7,6(9)              point to EX Messages                 01500004
         LH    8,0(9)              GET TOTAL LENGTH OF SF               01510004
         SH    8,=H'6'             is now zero ?                        01520004
         BZ    NOMOREEX            yes ... no message to print          01530004
         LA    7,1(7)              point after NL                       01540004
         BCTR  8,0                 adjust length                        01550004
NEXTEXM  DS    0H                                                       01560004
         LR    3,7                 point to next message                01570004
NEXTEXB  DS    0H                                                       01580004
         CLI   0(3),X'15'                                               01590004
         BE    EXMSG                                                    01600004
         LA    3,1(3)                                                   01610004
         BCT   8,NEXTEXB                                                01620004
EXMSG    DS    0H                                                       01630004
         LA    0,LOG+2                                                  01640004
         LA    1,L'LOG-2                                                01650004
         LR    2,7                                                      01660004
         LR    7,3                 save pointer to next message         01670004
         SR    3,2                 get length of current message        01680004
*        BCTR  3,0                                                      01690004
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     01700004
         MVCL  0,2                                                      01710004
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       01720004
         LTR   8,8                                                      01730004
         BZ    NOMOREEX                                                 01740004
         LA    7,1(7)              jump over NL (or end of message)     01750004
         BCT   8,NEXTEXM           adjust length                        01760004
NOMOREEX DS    0H                                                       01770004
*                                                                       01780004
NOTAUTH  DS    0H                                                       01820110
ERROR    DS    0H                                                       01820210
RETURN   DS    0H                                                       01820311
         EXEC  CICS RETURN                                              01821010
*                                                                       01830004
LOGHDR   DC    C'AO/Batch    dd-mm-yyyy hh:mm:ss    Request received frX01840006
               om Job jjjjjjjj pppppppp ssssssss'                       01850004
TRHDR    DC    C'.... Translate Stage: xxxxx Message(s),  Severity xxx' 01860004
EXHDR    DC    C'....   Execute Stage: xxxxx Resource(s), Error    xxx' 01870004
BADMSG   DC    C'Transaction xxxx is not supported'                     01880004
U7MSG    DC    C'Link to U7SVC failed'                                  01881015
         LTORG                                                          01890004
*                                                                       01900004
******** **                                                             01910004
*    C O M M A R E A                                                    01920004
******** **                                                             01930004
COMMAREA DSECT                                                          01940004
COMMJOBN DS    CL8                                                      01950004
COMMPSTN DS    CL8                                                      01960004
COMMJSTN DS    CL8                                                      01970004
         DS    CL8                                                      01980001
         DS    CL8                                                      01990001
COMMCMDL DS    H                                                        02000001
COMMCMD  DS    0C                                                       02010001
         ORG   COMMAREA                                                 02011007
#CL      DS    H                                                        02011111
#SYSNM   DS    CL8 MVS System Name                                      02011208
#SMFID   DS    CL4 SMF Identifier                                       02011310
#OSLVL   DS    CL6 MVS System Level                                     02011409
#JOBNM   DS    CL8 CICS JobName                                         02012108
#APPLID  DS    CL8 CICS Application Identifier                          02012208
#SYSID   DS    CL4 CICS System Identifier                               02013008
#TSLVL   DS    CL6 CICS TS Level                                        02014008
#CLN     EQU   *-COMMAREA                                               02015011
         ORG   *                                                        02017007
******** **                                                             02020001
*    D Y N A M I C  S T O R A G E  A R E A                              02030001
******** **                                                             02040001
         DFHEISTG                                                       02050001
DFHEISTG DSECT                                                          02060001
D        DS    D                                                        02070001
CSPROG   DS    CL8                                                      02080001
SECSTAT  DS    F                                                        02090001
PARM     DS    5A                                                       02100001
CMD      DS    CL1022                                                   02110001
CMDL     DS    H                                                        02120001
FLGS     DS    X                                                        02130001
OUTL     DS    H                                                        02140001
*                                                                       02150001
LOG      DS    CL124                                                    02160001
ABSTIME  DS    PL8                                                      02170001
*                                                                       02180001
******** **                                                             02190001
         DFHEIEND                                                       02200001
         YREGS                                                          02210001
*                                                                       02210107
         CVT   DSECT=YES                                                02211007
*        IHAASCB                                                        02211107
         IEESMCA                                                        02212007
         END                                                            02220001
