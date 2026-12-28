AOMWTO   CSECT                                                          00010000
AOMWTO   AMODE 31                                                       00020004
AOMWTO   RMODE 24                                                       00030000
         SAVE  (14,12)                                                  00040000
         LR    10,15                                                    00050000
         USING AOMWTO,10                                                00060001
         LA    15,LSA                                                   00070000
         USING LSA,13                                                   00080000
         ST    15,8(13)                SAVE IN HSA                      00090000
         ST    13,4(15)                SAVE IN LSA                      00100000
         LR    13,15                                                    00110000
*                                                                       00120000
         LOAD  EP=IKJTSOEV,LOADPT=IKJTSOEV                              00120100
         LR    15,0                                                     00120200
         CALL  (15),(TSORSVD,TSORC,TSORS,TSOABND,TSOCPPL),VL            00120300
         L     15,TSORC                                                 00120400
         LTR   15,15                                                    00120500
         BZ    TSOENV                                                   00120600
*                                                                       00120700
         WTO   '!AOM000E Unable to initialize TSO/E environment',      *00120800
               ROUTCDE=11                                               00120900
*                                                                       00121000
         L     2,TSORC                                                  00121100
         L     3,TSORS                                                  00121200
         L     4,TSOABND                                                00121300
         ABEND 999,REASON=1,,STEP                                       00121400
*                                                                       00121500
TSOENV   DS    0H                                                       00121600
         L     1,TSOCPPL                                                00121700
         LM    1,4,0(1)                                                 00121800
         ST    2,CSPLUPT                                                00121900
         ST    4,CSPLECT                                                00122000
         ST    2,PPLUPT                                                 00123000
         ST    4,PPLECT                                                 00124000
*                                                                       00124100
COMCSCB  DS    0H                                                       00124218
         EXTRACT COMM,FIELDS=(COMM)                                     00124318
*                                                                       00124418
         L     6,COMM                                                   00124519
         USING COMLIST,6                                                00124619
         L     3,COMCIBPT                                               00124718
         USING CIB,3                                                    00124818
         LTR   3,3                                                      00124918
         BZ    SETCOUNT                                                 00125018
         BAL   9,DELCIB                Delete START CIB                 00125118
*                                                                       00125218
SETCOUNT DS    0H                                                       00125318
         QEDIT ORIGIN=COMCIBPT,CIBCTR=255                               00125418
*                                                                       00125518
         OPEN  (SYSIN),MODE=31                                          00125600
         TM    SYSIN+DCBOFLGS-IHADCB,DCBOFOPN                           00125700
         BNO   NOSYSIN                                                  00125800
         SR    5,5                                                      00125900
READ     DS    0H                                                       00126000
         MVI   LINEX,X'40'                                              00126100
         MVC   LINEX+1(L'LINEX-1),LINEX                                 00126200
         GET   SYSIN,LINEX                                              00126300
         LA    5,1(,5)                                                  00126400
*                                                                       00126500
         CH    5,=H'1'                                                  00126600
         BH    ONLYD                                                    00126700
         SR    0,0                                                      00126800
         WTO   TEXT=((LINEXL,D)),                                      X00126900
               ROUTCDE=(2,11),                                         X00127000
               DESC=(4)                                                 00127100
         ST    1,CONNECT                                                00127200
         B     READ                                                     00127300
*                                                                       00127400
ONLYD    DS    0H                                                       00127500
         WTO   TEXT=((LINEXL,D)),                                      X00127600
               CONNECT=CONNECT,                                        X00127700
               ROUTCDE=(2,11),                                         X00127800
               DESC=(4)                                                 00127900
         B     READ                                                     00128000
*                                                                       00128100
LINEXL   DC    AL2(72)                                                  00128200
LINEX    DC    CL80' '                                                  00128300
*                                                                       00128400
EOF      DS    0H                                                       00128500
         CLOSE (SYSIN),MODE=31                                          00128600
         LTR   5,5                                                      00128700
         BZ    EMPTY                                                    00128800
         WTO   TEXT=((,E)),                                            X00128900
               CONNECT=CONNECT,                                        X00129000
               ROUTCDE=(2,11),                                         X00129100
               DESC=(4)                                                 00129200
         B     WAIT                                                     00129318
*                                                                       00129400
EMPTY    DS    0H                                                       00129500
         WTO   '!AOM000E Unable to read from file SYSIN',              *00129600
               ROUTCDE=11                                               00129700
         ABEND 999,REASON=2,,STEP                                       00129800
*                                                                       00129900
NOSYSIN  DS    0H                                                       00130000
         WTO   '!AOM000E Unable to open file SYSIN',                   *00130100
               ROUTCDE=11                                               00130200
         ABEND 999,REASON=3,,STEP                                       00131000
*                                                                       00140000
*                                                                       00260000
WAIT     DS    0H                                                       00270000
         WTO   '!AOM000I Waiting for requests',ROUTCDE=11               00280000
WAIT020  DS    0H                                                       00290000
         L     1,COMECBPT                                               00300000
         WAIT  ECB=(1)                                                  00310000
         L     3,COMCIBPT                                               00320000
         USING CIB,3                                                    00330000
*                                                                       00340000
         CLI   CIBVERB,CIBMODFY                                         00350000
         BE    MODIFY                                                   00360000
         CLI   CIBVERB,CIBSTOP                                          00370000
         BE    STOP                                                     00380000
*                                                                       00390000
         BAL   9,DELCIB                                                 00400000
         B     WAIT                                                     00410000
*                                                                       00420000
MODIFY   DS    0H                                                       00430000
         LA    9,WAIT                                                   00440000
         LH    15,CIBDATLN                                              00450000
         LTR   15,15                                                    00460000
         BZ    DELCIB                                                   00470000
*                                                                       00480000
         LA    1,4(,15)                                                 00490000
         STH   1,CBUFL                 SAVE LENGTH OF RESPONSE          00500000
         XC    CBUFO,CBUFO                                              00510000
         BCTR  15,0                                                     00520000
         MVC   CBUFDAT(0),CIBDATA                                       00530000
         EX    15,*-6                                                   00540000
*                                                                       00580000
         LA    0,1+4+9(,15)                                             00590014
         STH   0,WTOL                  SET LENGTH FOR WTO               00591000
         MVC   WTOL+4+9(0),CBUFDAT                                      00592000
         EX    15,*-6                                                   00593000
         WTO   MF=(E,WTOL)                                              00594010
*                                                                       00595000
         LA    15,255                                                   00596000
         SLL   15,24                                                    00597000
         ST    15,ANS                  PRESET ANS WITH X'FF000000'      00598000
*                                                                       00599000
         CALLTSSR EP=IKJSCAN,MF=(E,CSPL)                                00600000
*                                                                       00600100
         TM    CSOAFLG,CSOAQM          QUESTION MARK ?                  00600200
         BO    MFYBAD                                                   00600300
         TM    CSOAFLG,CSOANOC         NO COMMAND ?                     00600400
         BO    MFYBAD                                                   00600500
         TM    CSOAFLG,CSOABAD         BAD COMMAND ?                    00600600
         BO    MFYBAD                                                   00600700
         TM    CSOAFLG,CSOAEXEC        IMPLICIT EXEC CMD ?              00600800
         BO    MFYBAD                                                   00600900
*                                                                       00601000
*        TM    CSOAFLG,CSOAVNP         VALID NO PARAMETERS ?            00601100
*        TM    CSOAFLG,CSOAVWP         VALID WITH PARAMETERS ?          00601200
*                                                                       00601300
         MVI   COMMAND,C' '                                             00601402
         MVC   COMMAND+1(L'COMMAND-1),COMMAND                           00601502
         L     15,CSOACNM              A(COMMAND)                       00601600
         LH    1,CSOALNM               L'COMMAND                        00601700
         BCTR  1,0                                                      00601800
         MVC   COMMAND(0),0(15)                                         00601902
         EX    1,*-6                                                    00602000
*                                                                       00602100
         CLC   =C'ABEND ',COMMAND                                       00602202
         BE    MFYABEND                                                 00602300
         CLC   =C'ECHO ',COMMAND                                        00602411
         BE    MFYECHO                                                  00602511
         CLC   =C'STOP ',COMMAND                                        00602611
         BE    MFYSTOP                                                  00602711
*                                                                       00602801
MFYBAD   DS    0H                                                       00602901
         WTO   '!AOM000E Invalid modify command received',ROUTCDE=11    00603001
         BAL   9,DELCIB                                                 00603101
         ABEND 999,REASON=4,,STEP                                       00603201
*                                                                       00603301
MFYSYN   DS    0H                                                       00603401
         WTO   '!AOM000E Syntax error in command input',ROUTCDE=11      00603501
         BAL   9,DELCIB                                                 00603601
         ABEND 999,REASON=5,,STEP                                       00603701
*                                                                       00603801
MFYABEND DS    0H                                                       00603901
         TM    CSOAFLG,CSOAVWP         VALID WITH PARAMETERS ?          00604001
         BO    MFYAPARS                                                 00604101
         MVC   ABENDCD,=F'999'                                          00604201
         MVC   ABENDRS,=F'0'                                            00604301
         B     MFYACMD                                                  00604401
MFYAPARS DS    0H                                                       00604501
         L     0,=V(PCLABEND)                                           00604601
         ST    0,PPLPCL                                                 00604701
         CALLTSSR EP=IKJPARS,MF=(E,PPL)                                 00604801
         LTR   15,15                                                    00604901
         BNZ   MFYSYN                                                   00605001
         L     9,ANS                                                    00605101
         USING PDLABEND,9                                               00605201
         TM    ACDV+6,X'80'            PARAMETER IS PRESENT ?           00605606
         BNO   MFYARS                  NO ...                           00605706
         L     1,ACDV                  GET A(VALUE)                     00606006
         MVC   ABENDCD,0(1)            GET VALUE                        00606106
MFYARS   DS    0H                                                       00606206
         TM    ARSV+6,X'80'            PARAMETER IS PRESENT ?           00606306
         BNO   MFYARLSA                NO ...                           00606406
         L     1,ARSV                                                   00606501
         MVC   ABENDRS,0(1)                                             00606601
         DROP  9                                                        00606701
MFYARLSA DS    0H                                                       00606806
         IKJRLSA ANS                                                    00606901
MFYACMD  DS    0H                                                       00607001
         BAL   9,DELCIB                                                 00607101
         LM    1,2,ABENDCD                                              00607201
         ABEND (1),REASON=(2),,STEP                                     00607301
*                                                                       00607401
MFYECHO  DS    0H                                                       00607511
         BAL   9,DELCIB                                                 00607611
         B     WAIT020                                                  00607712
*                                                                       00607811
MFYSTOP  DS    0H                                                       00607911
         TM    CSOAFLG,CSOAVWP         VALID WITH PARAMETERS ?          00608011
         BO    MFYSPARS                                                 00608111
STOP     DS    0H                                                       00608211
         MVC   STOPRC,=F'0'                                             00608311
         B     MFYSCMD                                                  00608411
MFYSPARS DS    0H                                                       00608511
         L     0,=V(PCLSTOP)                                            00608611
         ST    0,PPLPCL                                                 00608711
         CALLTSSR EP=IKJPARS,MF=(E,PPL)                                 00608811
         LTR   15,15                                                    00608911
         BNZ   MFYSYN                                                   00609011
         L     9,ANS                                                    00609111
         USING PDLSTOP,9                                                00609211
         TM    SRCV+6,X'80'            PARAMETER IS PRESENT ?           00609311
         BNO   MFYSRLSA                NO ...                           00609411
         L     1,SRCV                                                   00609511
         MVC   STOPRC,0(1)                                              00609611
         DROP  9                                                        00609711
MFYSRLSA DS    0H                                                       00609811
         IKJRLSA ANS                                                    00609911
MFYSCMD  DS    0H                                                       00610011
         BAL   9,DELCIB                                                 00610111
         L     15,STOPRC                                                00611000
*                                                                       00620000
RETURN   DS    0H                                                       00630000
         L     13,4(13)                                                 00640000
         RETURN (14,12),T,RC=(15)                                       00650000
*                                                                       00660000
*                                                                       00670000
DELCIB   DS    0H                                                       00680000
         QEDIT ORIGIN=COMCIBPT,BLOCK=(3)     DELETE CIB                 00690000
         BR    9                                                        00700000
*                                                                       00710000
LSA      DC    18F'0'                                                   00720000
CONNECT  DC    F'0'                                                     00730000
COMM     DS    A                                                        00740000
*                                                                       00750000
COMMAND  DS    CL8                                                      00751002
*                                                                       00752002
IKJTSOEV DC    A(0)                    a(IKJTSOEV)                      00760000
*                                                                       00770000
TSORSVD  DC    F'0'                    reserved                         00780000
TSORC    DC    F'0'                    return code                      00790000
TSORS    DC    F'0'                    reason code                      00800000
TSOABND  DC    F'0'                    abend code                       00810000
TSOCPPL  DC    F'0'                    a(cppl)                          00820000
*                                                                       00830000
CBUF     DS    0H                      COMMAND BUFFER                   00840000
CBUFL    DS    H                       LENGTH                           00850000
CBUFO    DS    H                       OFFSET                           00860000
CBUFDAT  DS    CL128                                                    00870000
*                                                                       00880000
PPL      DS    0A                      PARSE PARAMETER BLOCK            00890000
PPLUPT   DC    A(0)                                                     00900000
PPLECT   DC    A(0)                                                     00910000
PPLECB   DC    A(CPECB)                                                 00920000
PPLPCL   DS    A                       PARSE CONTROL LIST               00930000
PPLANS   DC    A(ANS)                                                   00940000
PPLCBUF  DC    A(CBUF)                                                  00950000
PPLUWA   DC    A(0)                                                     00960000
*                                                                       00970000
CPECB    DC    F'0'                                                     00980000
ANS      DC    F'0'                    PARSE ANSWER AREA                00990000
*                                                                       01000000
CSPL     DS    0F                      COMMAND SCAN PARAMETER LIST      01010000
CSPLUPT  DC    A(0)                    A(UPT)                           01020000
CSPLECT  DC    A(0)                    A(ECT)                           01030000
         DC    A(CPECB)                                                 01040000
         DC    A(CSPFLG)                                                01050000
         DC    A(CSOA)                                                  01051000
         DC    A(CBUF)                                                  01052000
*                                                                       01052100
CSOA     DS    0F                      COMMAND SCAN OUTPUT AREA         01052200
CSOACNM  DS    A                       COMMAND NAME                     01052300
CSOALNM  DS    H                       COMMAND NAME LENGTH              01052400
CSOAFLG  DS    X                       FLAG FIELD                       01052500
CSOAVWP  EQU   X'80'    VALID WITH PARAMETERS                           01052600
CSOAVNP  EQU   X'40'    VALID NO   PARAMS                               01052700
CSOAQM   EQU   X'20'    QUESTION MARK                                   01052800
CSOANOC  EQU   X'10'    NO COMMAND                                      01052900
CSOABAD  EQU   X'08'    BAD CMD NAME                                    01053000
CSOAEXEC EQU   X'04'    IMPLICIT EXEC COMMAND NAME                      01053100
         DS    X                       RESERVED                         01053200
*                                                                       01053300
CSPFLG   DC    F'0'                    SYNTAX CHECK THE COMMAND NAME    01053400
*                                                                       01053500
PCLABEND IKJPARM DSECT=PDLABEND                                         01053600
ACDKWD   IKJKEYWD                                                       01053706
         IKJNAME 'CODE',SUBFLD=ACDSF,                                  X01053801
               ALIAS=('ABENDCODE','ABENDCD')                            01053901
ARSKWD   IKJKEYWD                                                       01054006
         IKJNAME 'REASON',SUBFLD=ARSSF,                                X01054101
               ALIAS=('RS','REASONCODE','REASONCD')                     01054201
ATXKWD   IKJKEYWD                                                       01054307
         IKJNAME 'TEXT',SUBFLD=ATXSF,                                  X01054407
               ALIAS=('DATA','INFO','DESCRIPTION','EXPLANATION')        01054507
ACDSF    IKJSUBF                                                        01055000
ACDV     IKJIDENT 'ABEND CODE',INTEG,PROMPT='ABEND CODE'                01056006
ARSSF    IKJSUBF                                                        01057000
ARSV     IKJIDENT 'ABEND REASON CODE',INTEG,PROMPT='REASON CODE'        01058006
ATXSF    IKJSUBF                                                        01058207
ATXV     IKJIDENT 'TEXT',CHAR                                           01058307
         IKJENDP                                                        01058407
*                                                                       01058507
PCLSTOP  IKJPARM DSECT=PDLSTOP                                          01058607
SRCKWD   IKJKEYWD                                                       01058707
         IKJNAME 'RC',SUBFLD=SRCSF,                                    X01058807
               ALIAS=('CODE','RETURNCODE','RETCD')                      01058907
STXKWD   IKJKEYWD                                                       01059007
         IKJNAME 'TEXT',SUBFLD=STXSF,                                  X01059107
               ALIAS=('DATA','INFO','DESCRIPTION','EXPLANATION')        01059207
SRCSF    IKJSUBF                                                        01059307
SRCV     IKJIDENT 'RETURN CODE',INTEG,PROMPT='RETURN CODE'              01059407
STXSF    IKJSUBF                                                        01059507
STXV     IKJIDENT 'TEXT',CHAR                                           01059607
         IKJENDP                                                        01059707
*                                                                       01059807
ABENDCD  DC    F'999'                  Default abend code               01059907
ABENDRS  DC    F'0'                                                     01060007
*                                                                       01060107
STOPRC   DC    F'0'                                                     01060207
*                                                                       01060307
WTOL     WTO   '!AOM000I                                               X01060414
                                                                       X01060507
                        ',MF=L                                          01060613
*                                                                       01060707
SYSIN    DCB   DSORG=PS,MACRF=(GM),DDNAME=SYSIN,EODAD=EOF               01061314
*                                                                       01062014
         PRINT ON,NOGEN                                                 01251000
         CVT   DSECT=YES                                                01252000
         DSECT                                                          01253000
         IEZCOM                                                         01254000
         DSECT                                                          01255000
CIB      IEZCIB                                                         01256000
         DCBD  DEVD=DA,DSORG=PS                                         01257000
         END   AOMWTO                                                   01258000
