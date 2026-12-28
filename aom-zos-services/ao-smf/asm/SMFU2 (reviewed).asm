SMFU2    RSECT                                                          00010002
SMFU2    AMODE ANY                                                      00011002
SMFU2    RMODE ANY                                                      00012002
         SAVE  (14,12),,SMFU2-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020000
         USING SMFU2,10                                                 00030000
         LR    10,15                                                    00040000
         LM    2,4,0(1)                                                 00050000
*                                                                       00050101
         L     7,8(,2)                 GET A(SMFWORK) FROM USER WORD    00050202
         LTR   7,7                     ALREADY ALLOCATED ?              00050302
         BNZ   HAVWRK                  YES ... REUSE WORKAREA           00050402
*                                                                       00050502
         STORAGE OBTAIN,LENGTH=SMFWLEN,SP=0,CALLRKY=YES                 00050602
         LR    7,1                                                      00050702
         ST    7,8(,2)                 SAVE A(SMFWORK) IN USER WORD     00050802
         USING SMFWORK,7                                                00050902
         XC    SMFWORK(SMFWLEN),SMFWORK  CLEAR WORKAREA                 00051002
         MVC   TIME1+4(4),DECIMAL      INIT PACKED DATE SIGN            00051102
         MVC   TIME98+4(4),DECIMAL     INIT PACKED DATE SIGN            00051202
         MVC   TIME99+4(4),DECIMAL     INIT PACKED DATE SIGN            00051302
*                                                                       00051402
HAVWRK   USING SMFWORK,7                                                00052002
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
DECIMAL  DC    X'0000000F'                                              00190901
         LTORG                                                          00191002
         DROP  7,10                                                     00191602
*                                                                       00191700
SMFWORK  DSECT                                                          00191712
TIME1    DS    CL8                     EARLIEST SMF RECORD (TME+DTE)    00191722
TIME98   DS    CL8                     LATEST SMF RECORD (TME+DTE)      00191732
TIME99   DS    CL8                     DUMP TRAILER (TME+DTE)           00191742
FLAGS    DS    X                                                        00191752
FLGTME1  EQU   X'40'                   TIME1 SET                        00191762
         DS    0F                                                       00191772
TDEVTYPE DS    0F                                                       00191782
TPMODEL  DS    C  UCBTBYT1             MAGNETIC TAPE MODEL BITS         00191792
TPOPTNS  DS    C  UCBTBYT2             MAGNETIC TAPE OPTIONS            001917A2
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS BYTE (X'80' = TAPE) 001917B2
TPUNIT   DS    C  UCBTBYT4             MAGNETIC CLASS DEVICE UNITS CODE 001917C2
SMFWLEN  EQU   *-SMFWORK                                                001917D2
*                                                                       001917E2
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
