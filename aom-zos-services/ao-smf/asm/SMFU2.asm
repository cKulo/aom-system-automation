SMFU2    CSECT                                                          00010000
         SAVE  (14,12),,SMFU2-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020000
         USING SMFU2,10                                                 00030000
         LR    10,15                                                    00040000
         LM    2,4,0(1)                                                 00050000
*                                                                       00050101
         TM    FLAGS,FLG2ND            FIRST TIME HERE ?                00050201
         BO    SELECT                  NO ...                           00050301
         OI    FLAGS,FLG2ND                                             00050401
*                                                                       00050501
         LA    0,TIME1                                                  00050601
         ST    0,8(,2)                 SET A(TIME1) IN USER FIELD       00050701
*                                                                       00051001
SELECT   DS    0H                                                       00052001
         USING SMF2,3                                                   00060001
         CLI   SMF2RTY,X'02'           DUMP HEADER ?                    00060101
         BE    SETSMF2                 YES ... MODIFY RECORD            00060201
         CLI   SMF2RTY,X'03'           DUMP TRAILER ?                   00060301
         BNE   SETIME                  NO ...                           00060401
         MVC   TIME99,SMF2TME          SAVE SMF.TME, SMF.DTE            00060501
         B     RETURN                                                   00060601
*                                                                       00060700
SETIME   DS    0H                                                       00060800
         TM    FLAGS,FLGTME1                                            00060900
         BO    SETIME1                                                  00061000
         OI    FLAGS,FLGTME1                                            00061100
         MVC   TIME1,SMF2TME                                            00061200
SETIME1  DS    0H                                                       00061300
         MVC   TIME98,SMF2TME          SAVE SMF.TME, SMF.DTE            00061501
         B     RETURN                                                   00061600
*                                                                       00061700
SETSMF2  DS    0H                                                       00061801
         DEVTYPE (4),TDEVTYPE                                           00062201
         CLI   DEVCLASS,X'80'          TAPE DEVICE ?                    00062301
         BE    RETURN                  YES ... NO ACTION                00063001
*                                                                       00064001
         LH    1,SMF2LEN               GET OLD RECSIZE                  00090000
         CH    1,=H'18'                ORIGINAL RECSIZE ?               00091000
         BNE   RETURN                  NO ...                           00092000
         LA    1,24(,1)                INCREASE RECORD TYPE X'02'       00100000
         STH   1,SMF2LEN               SET NEW LENGTH                   00110000
         XC    SMF3TME,SMF3TME         INIT FIELDS                      00110100
         XC    SMFXTME,SMFXTME                                          00110200
         XC    SMFXETME,SMFXETME                                        00110300
         MVC   SMF3DTE,DECIMAL         INIT FIELDS                      00110400
         MVC   SMFXDTE,DECIMAL                                          00110500
         MVC   SMFXEDTE,DECIMAL                                         00110600
*                                                                       00120000
RETURN   RETURN (14,12),T,RC=0                                          00180000
*                                                                       00181000
         DS    0A                                                       00183000
TIME1    DC    0CL8' ',A(0),PL4'0'                                      00190200
TIME98   DC    0CL8' ',A(0),PL4'0'                                      00190300
TIME99   DC    0CL8' ',A(0),PL4'0'                                      00190400
FLAGS    DC    X'00'                                                    00190500
FLG2ND   EQU   X'80'                   2ND ENTRY DONE                   00190600
FLGTME1  EQU   X'40'                   TIME1 SET                        00190700
DECIMAL  DC    X'0000000F'                                              00190901
TDEVTYPE DS    0F                                                       00191001
TPMODEL  DS    C  UCBTBYT1             MAGNETIC TAPE MODEL BITS         00191101
TPOPTNS  DS    C  UCBTBYT2             MAGNETIC TAPE OPTIONS            00191201
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS BYTE (X'80' = TAPE) 00191301
TPUNIT   DS    C  UCBTBYT4             MAGNETIC CLASS DEVICE UNITS CODE 00191401
*                                                                       00191501
         DROP  10                                                       00191600
*                                                                       00191700
SMF2     DSECT                                                          00191800
SMF2LEN  DS    H           RECORD LENGTH                                00191900
SMF2SEG  DS    H                                                        00192000
SMF2FLG  DS    X                                                        00192100
SMF2RTY  DS    X                                                        00192200
SMF2TME  DS    XL4         TIME SINCE MIDNIGHT, HUNDREDTHS OF A SECOND  00193000
SMF2DTE  DS    XL4         DATE, 00YYDDDF                               00194000
SMF2SID  DS    CL4         SYSTEM IDENTIFICATION                        00195000
SMF3TME  DS    XL4         DUMP END TIME                                00196000
SMF3DTE  DS    XL4         DUMP END DATE                                00197000
SMFXTME  DS    XL4         START TIME                                   00198000
SMFXDTE  DS    XL4         START DATE                                   00199000
SMFXETME DS    XL4         END TIME                                     00199100
SMFXEDTE DS    XL4         END DATE                                     00199200
         END   SMFU2                                                    00200000
