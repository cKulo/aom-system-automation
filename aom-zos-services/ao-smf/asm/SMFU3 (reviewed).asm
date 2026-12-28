SMFU3    RSECT                                                          00010003
SMFU3    AMODE 24                                                       00011003
SMFU3    RMODE 24                                                       00012003
         SAVE  (14,12),,SMFU3-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020020
         USING SMFU3,10                                                 00030002
         LR    10,15                                                    00040002
         LM    2,4,0(1)                                                 00090002
*                                                                       00100002
* REWRITE RECORD TYPE '02'X, IF OUTDD TO DASD                           00100123
*                                                                       00100223
         STORAGE OBTAIN,LENGTH=WORKLEN,LOC=BELOW,SP=0                   00100413
         LR    8,1                                                      00100512
         USING WORKAREA,8                                               00100613
         LA    15,LSA                                                   00100713
         ST    13,4(,15)                                                00100813
         ST    15,8(,13)                                                00100913
         LR    13,15                                                    00100A13
*                                                                       00101012
         DEVTYPE (4),TDEVTYPE                                           00101122
         CLI   DEVCLASS,X'80'          TAPE DEVICE ?                    00101222
         BE    RETURN                  YES ... NO ACTION                00101322
*                                                                       00101422
         MVC   DCBAREA(DCBLEN),DCBMOD  COPY DCB TEMPLATE                00101523
         MVC   DECBAREA(DECBLEN),DECBMOD COPY DECB TEMPLATE             00101623
         MVC   DCBAREA+DCBDDNAM-IHADCB(8),0(4)                          00102023
         OPEN  (DCBAREA,UPDAT)                                          00110003
         TM    DCBAREA+DCBOFLGS-IHADCB,DCBOFOPN                         00120003
         BNO   RETURN                                                   00130002
*                                                                       00131012
         READ  DECBAREA,SF,DCBAREA,BUFFER,MF=E                          00140008
         CHECK DECBAREA                                                 00140108
         CLI   SMF2RTY,X'02'           DUMP HEADER ?                    00140212
         BNE   CLOSERET                NO ...                           00140313
         CLC   SMF2LEN,=X'002A'        MODIFIED RECORD LENGTH ?         00140417
         BNE   CLOSERET                NO ...                           00140515
         L     5,8(,2)                 GET A(SMFWORK) FROM SMFU2        00141004
         LTR   5,5                     END TIME SUPPLIED ?              00142012
         BZ    CLOSERET                NO ...                           00143013
         MVC   SMF3TME(8),16(5)                                         00151016
         CLC   SMFXDTE,=X'0000000F'                                     00151128
         BE    SETSMFX                                                  00151228
         CLC   SMFXDTE,0+4(5)                                           00151328
         BL    SETSMFXE                                                 00151427
SETSMFX  MVC   SMFXTME(8),0(5)                                          00151528
SETSMFXE CLC   SMFXEDTE,8+4(5)                                          00151627
         BH    REWRITE                                                  00151725
         MVC   SMFXETME(8),8(5)                                         00151825
*                                                                       00151912
REWRITE  WRITE DECBAREA,SF,DCBAREA,BUFFER,MF=E                          00152026
         CHECK DECBAREA                                                 00153008
*                                                                       00160003
CLOSERET DS    0H                                                       00165003
         CLOSE DCBAREA                                                  00170003
*                                                                       00180002
RETURN   DS    0H                                                       00190002
         L     5,8(,2)                 GET A(SMFWORK) FROM SMFU2        00190103
         LTR   5,5                     ALLOCATED ?                      00190203
         BZ    FREEOWN                 NO ...                           00190303
         XC    8(4,2),8(2)             CLEAR USER WORD                  00190403
         STORAGE RELEASE,LENGTH=32,ADDR=(5),SP=0                        00190503
FREEOWN  L     13,4(,13)                                                00190603
         STORAGE RELEASE,LENGTH=WORKLEN,ADDR=(8),SP=0                   00191013
         RETURN (14,12),T,RC=0                                          00210004
*                                                                       00220002
         READ  DECBMOD,SF,MF=L                                          00231008
DECBLEN  EQU   *-DECBMOD                                                00232008
DCBMOD   DCB   DDNAME=DUMPOUT,MACRF=(R,W),DSORG=PS,EODAD=CLOSERET       00240030
DCBLEN   EQU   *-DCBMOD                                                 00240050
         LTORG                                                          00240117
         DROP  8,10                                                     00240214
*                                                                       00240313
WORKAREA DSECT                                                          00240413
LSA      DS    18F                                                      00240513
DECBAREA DS    CL(DECBLEN)                                              00240613
DCBAREA  DS    CL(DCBLEN)                                               00240713
TDEVTYPE DS    0F                                                       00240813
TPMODEL  DS    C  UCBTBYT1             MAGNETIC TAPE MODEL BITS         00240913
TPOPTNS  DS    C  UCBTBYT2             MAGNETIC TAPE OPTIONS            00240A13
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS BYTE (X'80' = TAPE) 00240B13
TPUNIT   DS    C  UCBTBYT4             MAGNETIC CLASS DEVICE UNITS CODE 00240C13
         DS    0D                                                       00240D13
BUFFER   DS    0CL32760                                                 00241013
BLKSIZE  DS    H                                                        00241112
         DS    H                                                        00241212
SMF2LEN  DS    H                                                        00241314
         DS    H                                                        00241412
SMF2FLG  DS    X                                                        00241512
SMF2RTY  DS    X                                                        00241612
SMF2TME  DS    XL4         TIME SINCE MIDNIGHT, HUNDREDTHS OF A SECOND  00241712
SMF2DTE  DS    XL4         DATE, 00YYDDDF                               00241812
SMF2SID  DS    CL4         SYSTEM IDENTIFICATION                        00241912
SMF3TME  DS    CL4         DUMP END TIME                                00242015
SMF3DTE  DS    CL4         DUMP END DATE                                00242115
SMFXTME  DS    CL4         START TIME                                   00242215
SMFXDTE  DS    CL4         START DATE                                   00242315
SMFXETME DS    CL4         END TIME                                     00242415
SMFXEDTE DS    CL4         END DATE                                     00242515
         ORG   BUFFER                                                   00243412
         DS    CL32760                                                  00243512
         ORG   *                                                        00244012
WORKLEN  EQU   *-WORKAREA                                               00244113
*                                                                       00245012
         DCBD  DEVD=TA,DSORG=PS                                         00250002
         END   SMFU3                                                    00260002
