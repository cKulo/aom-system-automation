*ASM XOPTS(CICS,NOPROLOG,NOEPILOG)                                      00001007
AOMCEMTA DFHEIENT CODEREG=R12,DATAREG=R11,EIBREG=R10                    00111404
         CLC   EIBCALEN,=H'0'      CALLED WITH COMMAREA ?               00111606
         BE    ERROR               NO - ERROR                           00111706
         CLC   EIBCALEN,=H'42'     MINIMUM LENGTH COMMAREA ?            00111806
         BL    ERROR               NO - ERROR                           00111906
*                                                                       00112002
         EXEC CICS HANDLE CONDITION                                    *00112102
                          NOTAUTH(NOTAUTH)                             *00112202
                          ERROR(ERROR)                                  00112302
*                                                                       00112402
         EXEC  CICS ADDRESS COMMAREA(R6)                                00112502
         USING COMMAREA,R6                                              00112602
*                                                                       00112702
         EXEC  CICS QUERY SECURITY LOG RESTYPE('TRANSATTACH')          *00112924
                    RESID(EIBTRNID) READ(SECSTAT)                       00113024
         CLC   SECSTAT,DFHVALUE(READABLE)                               00114024
         BNE   ERROR                                                    00115024
*                                                                       00117000
*        EXEC  CICS QUERY SECURITY NOLOG READ(READSTAT)                 00117124
*                   RESTYPE('TRANSACTION') RESID(EIBTRNID)              00117224
                                                                        00117323
         LA    14,CEMTCMD                                               00117423
         LA    15,1022                                                  00117523
         LA    0,COMMCMD                                                00117623
         LH    1,COMMCMDL                                               00117723
         STH   1,CEMTCMDL                                               00117823
         ICM   1,B'1000',=X'40'    SET PADDING CHAR                     00117923
         MVCL  14,0                COPY COMMAND STRING                  00118023
         LA    15,CEMTCMD                                               00119000
         ST    15,CEMTPARM+0       SET ADDRESS OF CMD IN SOURCE FORM    00120000
*                                                                       00130000
         LA    15,CEMTCMDL                                              00160000
         ST    15,CEMTPARM+4       SET ADDRESS OF INPUT LENGTH FIELD    00170000
*                                                                       00180000
         MVI   CEMTFLGS,X'00'      DO NOT DISPLAY OUTPUT ON TERMINAL    00190000
         LA    15,CEMTFLGS                                              00200000
         ST    15,CEMTPARM+8                                            00210000
*                                                                       00220000
         LA    15,COMMAREA         SET ADDRESS OF OUTPUT AREA           00230000
         ST    15,CEMTPARM+12                                           00240000
*                                                                       00250000
         LH    15,EIBCALEN                                              00260000
         STH   15,CEMTOUTL                                              00261000
         LA    15,CEMTOUTL                                              00262000
         ST    15,CEMTPARM+16      SET ADDRESS OF OUTPUT LENGTH FIELD   00263000
*                                                                       00264000
         MVI   LOG,C' '                                                 00264109
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00264211
         MVC   LOG(L'LOGHDR),LOGHDR                                     00264310
         EXEC CICS ASKTIME ABSTIME(ABSTIME)                             00264409
         EXEC CICS FORMATTIME ABSTIME(ABSTIME)                         *00264509
                   DDMMYYYY(LOG+12) DATESEP('.')                       *00264611
                   TIME(LOG+23) TIMESEP(':')                            00264711
         MVC   LOG+61(8),COMMJOBN                                       00264809
         MVC   LOG+70(8),COMMPSTN                                       00264909
         MVC   LOG+79(8),COMMJSTN                                       00265009
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00265109
*                                                                       00265213
         MVI   LOG,C' '                                                 00265313
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00265413
         MVC   LOG+2(L'LOG-2),CEMTCMD                                   00265513
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00265613
*                                                                       00265709
         EXEC  CICS LINK PROGRAM('DFHEMTA') COMMAREA(CEMTPARM)          00265800
*                                                                       00266000
         MVI   LOG,C' '                                                 00267011
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00267111
*        EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(1)         00267213
         MVC   LOG+2(L'TRHDR),TRHDR                                     00267313
         LA    9,COMMAREA          A(COMMAREA)                          00267412
         LH    14,2(9)             get number of messages from TR       00267512
         CVD   14,D                CONVERT CODE                         00267612
         OI    D+7,X'0F'                                                00267711
         UNPK  LOG+24(5),D+5(3)                                         00267813
         LH    14,4(9)             get highestmessage severity          00267912
         CVD   14,D                CONVERT CODE                         00268012
         OI    D+7,X'0F'                                                00268111
         UNPK  LOG+52(3),D+6(2)                                         00268213
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00268311
*                                                                       00268411
         LA    7,6(9)              point to TR Messages                 00268515
         LH    8,0(9)              GET TOTAL LENGTH OF SF               00268615
         SH    8,=H'6'             is now zero ?                        00268715
         BZ    NOMORETR            yes ... no message to print          00268815
         LA    7,1(7)              point after NL                       00268915
         BCTR  8,0                 adjust length                        00269015
NEXTTRM  DS    0H                                                       00269117
         LR    3,7                 point to next message                00269616
NEXTTRB  DS    0H                                                       00269715
         CLI   0(3),X'15'                                               00269816
         BE    TRMSG                                                    00269915
         LA    3,1(3)                                                   00270016
         BCT   8,NEXTTRB                                                00270117
TRMSG    DS    0H                                                       00270215
         LA    0,LOG+2                                                  00270315
         LA    1,L'LOG-2                                                00270415
         LR    2,7                                                      00270515
         LR    7,3                 save pointer to next message         00270616
         SR    3,2                 get length of current message        00270716
*        BCTR  3,0                                                      00270817
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     00270915
         MVCL  0,2                                                      00271015
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00271115
         LTR   8,8                                                      00271322
         BZ    NOMORETR                                                 00271422
         LA    7,1(7)              jump over NL (or end of message)     00271522
         BCT   8,NEXTTRM           adjust length                        00271619
NOMORETR DS    0H                                                       00271715
*                                                                       00271814
                                                                        00271915
         LH    14,0(9)             get length of SF from TR             00272014
         LA    9,0(14,9)           point to SF from EX                  00272114
         MVI   LOG,C' '                                                 00272214
         MVC   LOG+1(L'LOG-1),LOG  CLEAR LOG LINE                       00272314
         MVC   LOG+2(L'EXHDR),EXHDR                                     00272414
         LH    14,2(9)             get number of resource from EX       00272512
         CVD   14,D                CONVERT CODE                         00272612
         OI    D+7,X'0F'                                                00272711
         UNPK  LOG+24(5),D+5(3)                                         00272813
         LH    14,4(9)             get code for last response           00272912
         CVD   14,D                CONVERT CODE                         00273012
         OI    D+7,X'0F'                                                00273111
         UNPK  LOG+52(3),D+6(2)                                         00273213
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00273311
*                                                                       00273411
         LA    7,6(9)              point to EX Messages                 00273518
         LH    8,0(9)              GET TOTAL LENGTH OF SF               00273618
         SH    8,=H'6'             is now zero ?                        00273718
         BZ    NOMOREEX            yes ... no message to print          00273818
         LA    7,1(7)              point after NL                       00273918
         BCTR  8,0                 adjust length                        00274018
NEXTEXM  DS    0H                                                       00274118
         LR    3,7                 point to next message                00274218
NEXTEXB  DS    0H                                                       00274318
         CLI   0(3),X'15'                                               00274418
         BE    EXMSG                                                    00274518
         LA    3,1(3)                                                   00274618
         BCT   8,NEXTEXB                                                00274718
EXMSG    DS    0H                                                       00274818
         LA    0,LOG+2                                                  00274918
         LA    1,L'LOG-2                                                00275018
         LR    2,7                                                      00275118
         LR    7,3                 save pointer to next message         00275218
         SR    3,2                 get length of current message        00275318
*        BCTR  3,0                                                      00275418
         ICM   3,B'1000',=X'40'    SET PADDING CHAR                     00275518
         MVCL  0,2                                                      00275618
         EXEC  CICS WRITEQ TD QUEUE('CSMT') FROM(LOG) LENGTH(124)       00275718
         LTR   8,8                                                      00275822
         BZ    NOMOREEX                                                 00275922
         LA    7,1(7)              jump over NL (or end of message)     00276018
         BCT   8,NEXTEXM           adjust length                        00276121
NOMOREEX DS    0H                                                       00276218
*                                                                       00276318
NOTAUTH  DS    0H                                                       00276411
ERROR    DS    0H                                                       00276511
         EXEC  CICS RETURN                                              00276611
*                                                                       00276700
LOGHDR   DC    C'CEMT/Batch  dd-mm-yyyy hh:mm:ss    Request received frX00276809
               om Job jjjjjjjj pppppppp ssssssss'                       00276909
TRHDR    DC    C'CEMT Translate Stage: xxxxx Message(s),  Severity xxx' 00277011
EXHDR    DC    C'CEMT   Execute Stage: xxxxx Resource(s), Error    xxx' 00277111
         LTORG                                                          00277208
*                                                                       00278008
******** **                                                             00280003
*    C O M M A R E A                                                    00281003
******** **                                                             00282003
COMMAREA DSECT                                                          00283003
COMMJOBN DS    CL8                                                      00284003
COMMPSTN DS    CL8                                                      00285003
COMMJSTN DS    CL8                                                      00286003
         DS    CL8                                                      00288003
         DS    CL8                                                      00288109
COMMCMDL DS    H                                                        00289003
COMMCMD  DS    0C                                                       00289103
******** **                                                             00289203
*    D Y N A M I C  S T O R A G E  A R E A                              00289303
******** **                                                             00289403
         DFHEISTG                                                       00289505
DFHEISTG DSECT                                                          00289603
D        DS    D                                                        00289711
SECSTAT  DS    F                                                        00289824
CEMTPARM DS    5A                                                       00289903
CEMTCMD  DS    CL1022                                                   00290003
CEMTCMDL DS    H                                                        00290103
CEMTFLGS DS    X                                                        00290203
CEMTOUTL DS    H                                                        00290303
*                                                                       00290409
LOG      DS    CL124                                                    00290509
ABSTIME  DS    PL8                                                      00291709
*                                                                       00291809
******** **                                                             00292003
         DFHEIEND                                                       00292104
         YREGS                                                          00293003
         END                                                            00300000
