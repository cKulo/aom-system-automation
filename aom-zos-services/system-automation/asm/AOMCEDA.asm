*ASM XOPTS(CICS,NOPROLOG,NOEPILOG)                                      00010000
AOMCEDA  DFHEIENT CODEREG=R12,DATAREG=R11,EIBREG=R10                    00020000
         CLC   EIBCALEN,=H'0'      CALLED WITH COMMAREA ?               00030000
         BE    ERROR               NO - ERROR                           00040000
         CLC   EIBCALEN,=H'42'     MINIMUM LENGTH COMMAREA ?            00050000
         BL    ERROR               NO - ERROR                           00060000
*                                                                       00070000
         EXEC CICS HANDLE CONDITION                                    *00080000
                          NOTAUTH(NOTAUTH)                             *00090000
                          ERROR(ERROR)                                  00100000
*                                                                       00110000
         EXEC  CICS ADDRESS COMMAREA(R6)                                00111000
         USING COMMAREA,R6                                              00112000
*                                                                       00112100
         EXEC  CICS QUERY SECURITY LOG RESTYPE('TRANSATTACH')          *00112200
                    RESID(EIBTRNID) READ(SECSTAT)                       00112300
         CLC   SECSTAT,DFHVALUE(READABLE)                               00112400
         BNE   ERROR                                                    00112500
*                                                                       00112600
*        EXEC  CICS QUERY SECURITY NOLOG READ(READSTAT)                 00112700
*                   RESTYPE('TRANSACTION') RESID(EIBTRNID)              00112800
                                                                        00112900
         LA    14,CEDACMD                                               00113000
         LA    15,1022                                                  00114000
         LA    0,COMMCMD                                                00115000
         LH    1,COMMCMDL                                               00116000
         STH   1,CEDACMDL                                               00117000
         ICM   1,B'1000',=X'40'    SET PADDING CHAR                     00117100
         MVCL  14,0                COPY COMMAND STRING                  00117200
         LA    15,CEDACMD                                               00117300
         ST    15,CEDAPARM+0       SET ADDRESS OF CMD IN SOURCE FORM    00117400
*                                                                       00117500
         LA    15,CEDACMDL                                              00117600
         ST    15,CEDAPARM+4       SET ADDRESS OF INPUT LENGTH FIELD    00117700
*                                                                       00117800
         MVI   CEDAFLGS,X'00'      DO NOT DISPLAY OUTPUT ON TERMINAL    00117900
         LA    15,CEDAFLGS                                              00118000
         ST    15,CEDAPARM+8                                            00119000
*                                                                       00120000
         LA    15,COMMAREA         SET ADDRESS OF OUTPUT AREA           00130000
         ST    15,CEDAPARM+12                                           00140000
*                                                                       00150000
         LH    15,EIBCALEN                                              00160000
         STH   15,CEDAOUTL                                              00170000
         LA    15,CEDAOUTL                                              00180000
         ST    15,CEDAPARM+16      SET ADDRESS OF OUTPUT LENGTH FIELD   00190000
*                                                                       00200000
         MVI   LOG,C' '                                                 00210000
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00220000
         MVC   LOG(L'LOGHDR),LOGHDR                                     00230000
         EXEC CICS ASKTIME ABSTIME(ABSTIME)                             00240000
         EXEC CICS FORMATTIME ABSTIME(ABSTIME)                         *00250000
                   DDMMYYYY(LOG+12) DATESEP('.')                       *00260000
                   TIME(LOG+23) TIMESEP(':')                            00261000
         MVC   LOG+61(8),COMMJOBN                                       00262000
         MVC   LOG+70(8),COMMPSTN                                       00263000
         MVC   LOG+79(8),COMMJSTN                                       00264000
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00265000
*                                                                       00265100
         MVI   LOG,C' '                                                 00265200
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00265300
         MVC   LOG+2(L'LOG-2),CEDACMD                                   00265400
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00265500
*                                                                       00265600
         EXEC  CICS LINK PROGRAM('DFHEDAP') COMMAREA(CEDAPARM)          00265700
*                                                                       00265800
         MVI   LOG,C' '                                                 00265900
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00266000
         MVC   LOG+2(L'TRHDR),TRHDR                                     00267100
         LA    9,COMMAREA          A(COMMAREA)                          00267200
         LH    14,2(9)             get number of messages from TR       00267300
         CVD   14,D                CONVERT CODE                         00267400
         OI    D+7,X'0F'                                                00267500
         UNPK  LOG+24(5),D+5(3)                                         00267600
         LH    14,4(9)             get highestmessage severity          00267700
         CVD   14,D                CONVERT CODE                         00267800
         OI    D+7,X'0F'                                                00267900
         UNPK  LOG+52(3),D+6(2)                                         00268000
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00268100
*                                                                       00268200
         LA    7,6(9)              point to TR Messages                 00268300
         LH    8,0(9)              GET TOTAL LENGTH OF SF               00268400
         SH    8,=H'6'             is now zero ?                        00268500
         BZ    NOMORETR            yes ... no message to print          00268600
         LA    7,1(7)              point after NL                       00268700
         BCTR  8,0                 adjust length                        00268800
NEXTTRM  DS    0H                                                       00268900
         LR    3,7                 point to next message                00269000
NEXTTRB  DS    0H                                                       00269100
         CLI   0(3),X'15'                                               00269200
         BE    TRMSG                                                    00269300
         LA    3,1(3)                                                   00269400
         BCT   8,NEXTTRB                                                00269500
TRMSG    DS    0H                                                       00269600
         LA    0,LOG+2                                                  00269700
         LA    1,L'LOG-2                                                00269800
         LR    2,7                                                      00269900
         LR    7,3                 save pointer to next message         00270000
         SR    3,2                 get length of current message        00270100
*        BCTR  3,0                                                      00270200
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     00270300
         MVCL  0,2                                                      00270400
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00270500
         LTR   8,8                                                      00270600
         BZ    NOMORETR                                                 00270700
         LA    7,1(7)              jump over NL (or end of message)     00270800
         BCT   8,NEXTTRM           adjust length                        00270900
NOMORETR DS    0H                                                       00271000
*                                                                       00271100
                                                                        00271200
         LH    14,0(9)             get length of SF from TR             00271300
         LA    9,0(14,9)           point to SF from EX                  00271400
         MVI   LOG,C' '                                                 00271500
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00271600
         MVC   LOG+2(L'EXHDR),EXHDR                                     00271700
         LH    14,2(9)             get number of resource from EX       00271800
         CVD   14,D                CONVERT CODE                         00271900
         OI    D+7,X'0F'                                                00272000
         UNPK  LOG+24(5),D+5(3)                                         00272100
         LH    14,4(9)             get code for last response           00272200
         CVD   14,D                CONVERT CODE                         00272300
         OI    D+7,X'0F'                                                00272400
         UNPK  LOG+52(3),D+6(2)                                         00272500
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00272600
*                                                                       00272700
         LA    7,6(9)              point to EX Messages                 00272800
         LH    8,0(9)              GET TOTAL LENGTH OF SF               00272900
         SH    8,=H'6'             is now zero ?                        00273000
         BZ    NOMOREEX            yes ... no message to print          00273100
         LA    7,1(7)              point after NL                       00273200
         BCTR  8,0                 adjust length                        00273300
NEXTEXM  DS    0H                                                       00273400
         LR    3,7                 point to next message                00273500
NEXTEXB  DS    0H                                                       00273600
         CLI   0(3),X'15'                                               00273700
         BE    EXMSG                                                    00273800
         LA    3,1(3)                                                   00273900
         BCT   8,NEXTEXB                                                00274000
EXMSG    DS    0H                                                       00274100
         LA    0,LOG+2                                                  00274200
         LA    1,L'LOG-2                                                00274300
         LR    2,7                                                      00274400
         LR    7,3                 save pointer to next message         00274500
         SR    3,2                 get length of current message        00274600
*        BCTR  3,0                                                      00274700
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     00274800
         MVCL  0,2                                                      00274900
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00275000
         LTR   8,8                                                      00275100
         BZ    NOMOREEX                                                 00275200
         LA    7,1(7)              jump over NL (or end of message)     00275300
         BCT   8,NEXTEXM           adjust length                        00275400
NOMOREEX DS    0H                                                       00275500
*                                                                       00275600
NOTAUTH  DS    0H                                                       00275700
ERROR    DS    0H                                                       00275800
         EXEC  CICS RETURN                                              00275900
*                                                                       00276000
LOGHDR   DC    C'CEDA/Batch  dd-mm-yyyy hh:mm:ss    Request received frX00276100
               om Job jjjjjjjj pppppppp ssssssss'                       00276200
TRHDR    DC    C'CEDA Translate Stage: xxxxx Message(s),  Severity xxx' 00276300
EXHDR    DC    C'CEDA   Execute Stage: xxxxx Resource(s), Error    xxx' 00276400
         LTORG                                                          00276500
*                                                                       00276600
******** **                                                             00276700
*    C O M M A R E A                                                    00276800
******** **                                                             00276900
COMMAREA DSECT                                                          00277000
COMMJOBN DS    CL8                                                      00278000
COMMPSTN DS    CL8                                                      00279000
COMMJSTN DS    CL8                                                      00280000
         DS    CL8                                                      00281000
         DS    CL8                                                      00282000
COMMCMDL DS    H                                                        00283000
COMMCMD  DS    0C                                                       00284000
******** **                                                             00285000
*    D Y N A M I C  S T O R A G E  A R E A                              00286000
******** **                                                             00287000
         DFHEISTG                                                       00288000
DFHEISTG DSECT                                                          00289000
D        DS    D                                                        00289100
SECSTAT  DS    F                                                        00289200
CEDAPARM DS    5A                                                       00289300
CEDACMD  DS    CL1022                                                   00289400
CEDACMDL DS    H                                                        00289500
CEDAFLGS DS    X                                                        00289600
CEDAOUTL DS    H                                                        00289700
*                                                                       00289800
LOG      DS    CL124                                                    00289900
ABSTIME  DS    PL8                                                      00290000
*                                                                       00291000
******** **                                                             00292000
         DFHEIEND                                                       00292100
         YREGS                                                          00292200
         END                                                            00292300
