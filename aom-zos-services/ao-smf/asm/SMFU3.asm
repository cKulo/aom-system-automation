SMFU3    CSECT                                                          00010002
         SAVE  (14,12),,SMFU3-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020020
         USING SMFU3,10                                                 00030002
         LR    10,15                                                    00040002
         LA    15,LSA                                                   00050002
         ST    13,4(,15)                                                00060002
         ST    15,8(,13)                                                00070002
         LR    13,15                                                    00080002
         LM    2,4,0(1)                                                 00090002
*                                                                       00100002
* REWRITE RECORD TYPE '02'X, IF OUTDD TO DASD                           00100123
*                                                                       00100223
         STORAGE OBTAIN,LENGTH=32760,LOC=BELOW                          00100412
         LR    8,1                                                      00100512
         USING BUFFER,8                                                 00100612
*                                                                       00101012
         DEVTYPE (4),TDEVTYPE                                           00101122
         CLI   DEVCLASS,X'80'          TAPE DEVICE ?                    00101222
         BE    RETURN                  YES ... NO ACTION                00101322
*                                                                       00101422
         MVC   DCB+DCBDDNAM-IHADCB(8),0(4)                              00102021
         OPEN  (DCB,UPDAT)                                              00110002
         TM    DCB+DCBOFLGS-IHADCB,DCBOFOPN                             00120002
         BNO   RETURN                                                   00130002
*                                                                       00131012
         READ  DECB,SF,DCB,BUFFER,MF=E                                  00140007
         CHECK DECB                                                     00140105
         CLI   SMF2RTY,X'02'           DUMP HEADER ?                    00140212
         BNE   RETURN                  NO ...                           00140312
         CLC   SMF2LEN,=X'002A'        MODIFIED RECORD LENGTH ?         00140417
         BNE   RETURN                  NO ...                           00140514
         L     5,8(,2)                 GET A(SMFTIME)                   00141004
         LTR   5,5                     END TIME SUPPLIED ?              00142012
         BZ    RETURN                  NO ...                           00143012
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
REWRITE  WRITE DECB,SF,DCB,BUFFER,MF=E                                  00152025
         CHECK DECB                                                     00153005
         CLOSE DCB                                                      00170002
*                                                                       00180002
RETURN   DS    0H                                                       00190002
         STORAGE RELEASE,LENGTH=32760,ADDR=(8)                          00191012
         L     13,4(,13)                                                00200002
         RETURN (14,12),T,RC=0                                          00210004
*                                                                       00220002
LSA      DS    18F                                                      00230002
         READ  DECB,SF,MF=L                                             00231006
DCB      DCB   DDNAME=DUMPOUT,MACRF=(R,W),DSORG=PS,EODAD=RETURN         00240029
         LTORG                                                          00240117
         DROP  10                                                       00240213
*                                                                       00240313
BUFFER   DSECT                                                          00241013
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
         ORG   BUFFER                                                   00242622
TDEVTYPE DS    0F                                                       00242722
TPMODEL  DS    C  UCBTBYT1             MAGNETIC TAPE MODEL BITS         00242822
TPOPTNS  DS    C  UCBTBYT2             MAGNETIC TAPE OPTIONS            00242922
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS BYTE (X'80' = TAPE) 00243022
TPUNIT   DS    C  UCBTBYT4             MAGNETIC CLASS DEVICE UNITS CODE 00243122
*                                                                       00243322
         ORG   BUFFER                                                   00243412
         DS    CL32760                                                  00243512
         ORG   *                                                        00244012
*                                                                       00245012
         DCBD  DEVD=TA,DSORG=PS                                         00250002
         END   SMFU3                                                    00260002
