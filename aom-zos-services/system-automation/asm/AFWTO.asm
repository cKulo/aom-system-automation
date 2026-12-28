         TITLE 'AFWTO - OPERATOR COMMUNICATION'                         00010000
*        REGISTER USAGE FOLLOWS...                                      00020000
R0       EQU   0                   WORK REG                             00030000
R1       EQU   1                   PTR TO INPUT PARM                    00040000
R2       EQU   2                   WORK REG                             00050000
R11      EQU   11                  PTR TO FIRST MESSAGE IF NOZERO PARM  00060000
R12      EQU   12                  BASE REG                             00070000
R13      EQU   13                  PTR TO SAVEAREA                      00080000
R14      EQU   14                  LINKAGE REG                          00090000
R15      EQU   15                  LINKAGE REG                          00100000
ML       EQU   72                  MSG LENGTH                           00110003
*                                                                       00120000
AFWTO    CSECT                     BEGINING OF PROGRAM                  00130000
         USING *,R12               SET UP BASE REG                      00140000
         SAVE  (14,12),,AFWTO..&SYSDATE    SAVE REGESTERS               00150000
         LR    R12,R15             SET UP ADDRESSABILITY                00160000
         LR    R2,R13              SAVE ADDR OF PREVIOUS SAVEAREA       00170000
         LA    R13,SAVE            POINT TO CURRENT SAVEAREA            00180000
         ST    R13,8(R2)           LINK PREVIOUS SAVEAREA TO SAVE       00190000
         ST    R2,4(R13)           LINK SAVE TO PREVIOUS SAVEAREA       00200000
         LR    R11,R1              PTR PARM ADDR - FIRST COMMAND        00210000
         L     R11,0(R11)          SAVE ADDR OF PARM IN R11             00220000
         LH    R2,0(R11)           LENGTH TO R2                         00230002
         C     R2,=F'0'            PARM LENGTH = 0?                     00240000
         BE    GETIN               YES - GET RECORD FROM SYSIN          00250000
         C     R2,=A(ML)           COMPARE LENGTH TO MAX LENGTH         00260002
         BNH   MOVE                LENGTH OF PARM OKAY                  00270000
         LA    R2,ML               RESET PARM LENGTH TO MAX             00280000
MOVE     BCTR  R2,0                LENGTH-1 FOR MVC                     00290002
         EX    R2,EXMVC            MOVE PARM INTO MSGAREA               00300000
         B     GOTIN               PROCESS FIRST MSG                    00310000
GETIN    TM    INPUT+48,X'10'      INPUT FILE OPEN?                     00320000
         BO    GET                 BR IF SO                             00330000
         OPEN  (INPUT)             OPEN IT                              00340000
         TM    INPUT+48,X'10'      DID IT OPEN                          00350000
         BZ    FIN                 NO - NO VERICATION (NO WTOR)         00360000
GET      GET   INPUT               READ RECORD FROM SYSIN               00370000
         MVC   WTOTXT,0(R1)        MOVE INPUT RECORD TO WTOTEXT AREA    00380002
GOTIN    CLC   WTOTXT,=CL(ML)' '   TEST FOR BLANK MESSAGE               00390002
         BE    GETIN               SKIP BLANK RECORD                    00400000
WTOR     MVC   REPLY,=CL2' '       CLEAR REPLY-BUFFER                   00410005
         WTOR  TEXT=(WTOL,REPLY,2,RPECB),ROUTCDE=(1,5,11)               00420005
         MVI   RPECB,0             CLEAR OUT ECB FOR REPLY              00430002
         WAIT  1,ECB=RPECB         WAIT FOR OPERATOR TO REPLY           00440000
         CLC   REPLY,=CL2'RD'      IS IT "RD"?                          00450005
         BE    WTOR                YES - RE-DISPLAY THE MESSAGE AGAIN   00460005
         CLC   REPLY,=CL2'GO'      IS IT "GO"?                          00470005
         BE    GETIN               YES - GOTO READ-SYSIN-ROUTINE        00480005
REPWTO   MVC   REPLY,=CL2' '       CLEAR REPLY-BUFFER                   00490005
         WTOR  'AFWTO - ONLY AF/OPERATOR SHOULD REPLY TO THIS MSG',    X00500006
               REPLY,2,RPECB,ROUTCDE=(1,5,11)                           00510002
         MVI   RPECB,0             CLEAR OUT ECB FOR REPLY              00520002
         WAIT  1,ECB=RPECB         WAIT FOR OPERATOR TO REPLY           00530002
         CLC   REPLY,=CL2'GO'      IS IT "GO"?                          00540002
         BE    GETIN               YES - GOTO READ-SYSIN-ROUTINE        00550004
         B     REPWTO              NO - REPEAT LAST WTOR                00560002
EOD      CLOSE (INPUT)             CLOSE INPUT                          00570002
FIN      L     R13,SAVE+4          RESTORE R13                          00580000
         RETURN (14,12),T,RC=0     RETURN TO MVS                        00590000
INPUT    DCB   DDNAME=SYSIN,DSORG=PS,MACRF=(GL),EODAD=EOD               00600000
EXMVC    MVC   WTOTXT(0),2(R11)    EXEC INSTRUCTION TO MOVE PARM        00610002
SAVE     DS    18F                 SAVE AREA                            00620000
RPECB    DC    F'0'                ECB FOR WTOR                         00630000
REPLY    DS    CL2                 REPLY FOR WTO                        00640001
WTOL     DC    AL2(ML)             LENGTH OF WTOR TEXT                  00650003
WTOTXT   DC    CL80' '             TEXT TO DISPLAY VIA WTOR             00660002
         LTORG                   , LTORG NEEDED FOR ADDRESSABILITY      00670002
         END                     , END OF PROGRAM                       00680002
