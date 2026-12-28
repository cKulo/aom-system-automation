SMFU3    RSECT                                                          00010003
SMFU3    AMODE 24                                                       00011003
SMFU3    RMODE 24                                                       00012003
*********************************************************************** 00013000
*                                                                     * 00013100
*  PROGRAM:     SMFU3 (IFASMFDP USER3 EXIT)                           * 00013200
*  AUTHOR:      CHRISTIAN KULOVITS                                    * 00013300
*  ENVIRONMENT: Z/OS - HIGH LEVEL ASSEMBLER (HLASM) - RENT / RSECT    * 00013400
*               AMODE 24 / RMODE 24 (REQUIRED FOR BSAM 24-BIT DCB)    * 00013500
*                                                                     * 00013600
*  DESCRIPTION:                                                       * 00013700
*    IFASMFDP USER3 EXIT INVOKED AT DUMPOUT CLOSE / END-OF-DUMP.      * 00013800
*    FOR NON-TAPE TARGETS (DASD), ALLOCATES A 24-BIT BELOW-THE-LINE   * 00013900
*    WORKAREA, OPENS DUMPOUT IN UPDATE MODE (OPEN (DCB,UPDAT)), READS * 00014000
*    THE FIRST PHYSICAL BLOCK VIA BSAM, VERIFIES THE 42-BYTE (X'002A')* 00014100
*    EXPANDED SMF TYPE 2 DUMP HEADER CREATED BY SMFU2, POPULATES THE  * 00014200
*    DUMP TRAILER TIMESTAMP (SMF3TME/DTE) AS WELL AS THE EARLIEST AND * 00014300
*    LATEST RECORD TIMESTAMPS (SMFXTME/DTE, SMFXETME/DTE) FROM THE    * 00014400
*    SMFU2 WORKAREA, AND REWRITES THE BLOCK IN-PLACE. FINALLY FREES   * 00014500
*    BOTH THE SMFU2 WORKAREA AND ITS OWN BELOW-THE-LINE WORKAREA.     * 00014600
*                                                                     * 00014700
*  INPUT PARAMETERS (R1 -> 3-WORD PARAMETER LIST):                    * 00014800
*    +0 (R2) = ADDRESS OF 3-WORD USER WORK AREA (WORD 3 = A(SMFWORK)) * 00014900
*    +4 (R3) = ADDRESS OF SMF TYPE 3 DUMP TRAILER RECORD              * 00015000
*    +8 (R4) = ADDRESS OF 8-BYTE DUMPOUT DDNAME                       * 00015100
*                                                                     * 00015200
*  REGISTER USAGE:                                                    * 00015300
*    R1      = PARAMETER LIST / STORAGE OBTAIN RETURN POINTER         * 00015400
*    R2-R4   = UNPACKED PARAMETER LIST ADDRESSES                      * 00015500
*    R5      = POINTER TO SMFU2 DYNAMIC WORKAREA (SMFWORK)            * 00015600
*    R8      = SMFU3 24-BIT DYNAMIC WORKAREA BASE REGISTER            * 00015700
*    R10     = PROGRAM BASE REGISTER                                  * 00015800
*    R13     = SAVE AREA POINTER (CHAINED TO LSA IN WORKAREA)         * 00015900
*    R14     = RETURN ADDRESS                                         * 00016000
*    R15     = ENTRY POINT ADDRESS / RETURN CODE ON EXIT (ALWAYS 0)   * 00016100
*                                                                     * 00016200
*  RETURN CODES (R15):                                                * 00016300
*    RC = 0  - NORMAL COMPLETION (ALWAYS)                             * 00016400
*                                                                     * 00016500
*********************************************************************** 00016600
         SAVE  (14,12),,SMFU3-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020020
         USING SMFU3,10                ESTABLISH ADDRESSABILITY         00030002
         LR    10,15                   LOAD BASE REGISTER FROM ENTRY    00040002
         LM    2,4,0(1)                R2=WORKAREA, R3=SMF3, R4=DDNAME  00090002
*                                                                       00100002
*********************************************************************** 00100010
*  ALLOCATE 24-BIT WORKAREA & CHAIN REGISTER SAVE AREA (LSA)          * 00100123
*********************************************************************** 00100223
         STORAGE OBTAIN,LENGTH=WORKLEN,LOC=BELOW,SP=0                   00100413
         LR    8,1                     SET R8 -> 24-BIT WORKAREA        00100512
         USING WORKAREA,8              MAP DYNAMIC WORKAREA             00100613
         LA    15,LSA                  GET LOCAL SAVE AREA ADDRESS      00100713
         ST    13,4(,15)               SAVE CALLER R13 IN BACKWARD PTR  00100813
         ST    15,8(,13)               STORE FORWARD PTR IN CALLER SA   00100913
         LR    13,15                   SET R13 -> LOCAL SAVE AREA       00100A13
*                                                                       00101012
*********************************************************************** 00101020
*  CHECK OUTPUT DEVICE CLASS; SKIP IN-PLACE UPDATE ON TAPE            * 00101030
*********************************************************************** 00101040
         DEVTYPE (4),TDEVTYPE          QUERY DUMPOUT DEVICE ATTRIBUTES  00101122
         CLI   DEVCLASS,X'80'          IS DUMPOUT A TAPE DEVICE?        00101222
         BE    RETURN                  YES -> SKIP UPDATE & CLEAN UP    00101322
*                                                                       00101422
*********************************************************************** 00101430
*  COPY REENTRANT DCB/DECB TEMPLATES & OPEN DUMPOUT FOR UPDATE        * 00101440
*********************************************************************** 00101450
         MVC   DCBAREA(DCBLEN),DCBMOD  COPY BSAM DCB TEMPLATE           00101523
         MVC   DECBAREA(DECBLEN),DECBMOD COPY BSAM DECB TEMPLATE        00101623
         MVC   DCBAREA+DCBDDNAM-IHADCB(8),0(4) SET DDNAME FROM PARM 3   00102023
         OPEN  (DCBAREA,UPDAT)         OPEN DUMPOUT IN UPDATE MODE      00110003
         TM    DCBAREA+DCBOFLGS-IHADCB,DCBOFOPN DID OPEN SUCCEED?       00120003
         BNO   RETURN                  NO  -> CLEAN UP & EXIT           00130002
*                                                                       00131012
*********************************************************************** 00131020
*  READ FIRST BLOCK, VALIDATE EXPANDED TYPE 2 HEADER & POPULATE TIMES * 00131030
*********************************************************************** 00131040
         READ  DECBAREA,SF,DCBAREA,BUFFER,MF=E READ FIRST PHYSICAL BLK  00140008
         CHECK DECBAREA                WAIT FOR READ COMPLETION         00140108
         CLI   SMF2RTY,X'02'           IS FIRST RECORD TYPE 2 HEADER?   00140212
         BNE   CLOSERET                NO  -> CLOSE & EXIT              00140313
         CLC   SMF2LEN,=X'002A'        IS LENGTH 42 BYTES (EXPANDED)?   00140417
         BNE   CLOSERET                NO  -> CLOSE & EXIT              00140515
         L     5,8(,2)                 GET A(SMFWORK) FROM USER WORD 3  00141004
         LTR   5,5                     WAS SMFU2 WORKAREA ALLOCATED?    00142012
         BZ    CLOSERET                NO  -> CLOSE & EXIT              00143013
         MVC   SMF3TME(8),16(5)        COPY TIME99 (TRAILER TME+DTE)    00151016
         CLC   SMFXDTE,=X'0000000F'    EARLIEST DATE UNINITIALIZED?     00151128
         BE    SETSMFX                 YES -> SET EARLIEST TIMESTAMP    00151228
         CLC   SMFXDTE,0+4(5)          EXISTING DATE < SMFU2 TIME1?     00151328
         BL    SETSMFXE                YES -> KEEP EARLIER TIMESTAMP    00151427
SETSMFX  MVC   SMFXTME(8),0(5)         SET EARLIEST RECORD TME+DTE      00151528
SETSMFXE CLC   SMFXEDTE,8+4(5)         EXISTING END DATE > TIME98?      00151627
         BH    REWRITE                 YES -> KEEP LATER TIMESTAMP      00151725
         MVC   SMFXETME(8),8(5)        SET LATEST RECORD TME+DTE        00151825
*                                                                       00151912
*********************************************************************** 00151920
*  REWRITE UPDATED FIRST BLOCK IN-PLACE & CLOSE DUMPOUT               * 00151930
*********************************************************************** 00151940
REWRITE  WRITE DECBAREA,SF,DCBAREA,BUFFER,MF=E REWRITE BLOCK IN-PLACE   00152026
         CHECK DECBAREA                WAIT FOR WRITE COMPLETION        00153008
*                                                                       00160003
CLOSERET DS    0H                                                       00165003
         CLOSE DCBAREA                 CLOSE DUMPOUT DATASET            00170003
*                                                                       00180002
*********************************************************************** 00180010
*  RELEASE SMFU2 WORKAREA & SMFU3 BELOW-THE-LINE WORKAREA             * 00180020
*********************************************************************** 00180030
RETURN   DS    0H                                                       00190002
         L     5,8(,2)                 GET A(SMFWORK) FROM USER WORD 3  00190103
         LTR   5,5                     IS SMFU2 WORKAREA ALLOCATED?     00190203
         BZ    FREEOWN                 NO  -> ONLY FREE OWN WORKAREA    00190303
         XC    8(4,2),8(2)             CLEAR USER WORD 3 POINTER        00190403
         STORAGE RELEASE,LENGTH=32,ADDR=(5),SP=0 FREE SMFU2 WORKAREA    00190503
FREEOWN  L     13,4(,13)               RESTORE CALLER SAVE AREA R13     00190603
         STORAGE RELEASE,LENGTH=WORKLEN,ADDR=(8),SP=0 FREE SMFU3 AREA   00191013
         RETURN (14,12),T,RC=0         RESTORE REGISTERS & EXIT         00210004
*                                                                       00220002
*********************************************************************** 00220010
*  REENTRANT BSAM DECB & DCB LIST-FORM TEMPLATES                      * 00220020
*********************************************************************** 00220030
         READ  DECBMOD,SF,MF=L         BSAM READ/WRITE DECB TEMPLATE    00231008
DECBLEN  EQU   *-DECBMOD               LENGTH OF DECB TEMPLATE          00232008
DCBMOD   DCB   DDNAME=DUMPOUT,MACRF=(R,W),DSORG=PS,EODAD=CLOSERET       00240030
DCBLEN   EQU   *-DCBMOD                LENGTH OF DCB TEMPLATE           00240050
         LTORG                                                          00240117
         DROP  8,10                    RELEASE WORKAREA & BASE REGS     00240214
*                                                                       00240313
*********************************************************************** 00240320
*  24-BIT DYNAMIC WORKAREA DSECT (VBS BLOCK + 42-BYTE TYPE 2 HEADER)  * 00240330
*********************************************************************** 00240340
WORKAREA DSECT                                                          00240413
LSA      DS    18F                     LOCAL REGISTER SAVE AREA         00240513
DECBAREA DS    CL(DECBLEN)             WORKING COPY OF BSAM DECB        00240613
DCBAREA  DS    CL(DCBLEN)              WORKING COPY OF BSAM DCB         00240713
TDEVTYPE DS    0F                      DEVTYPE OUTPUT AREA (4 BYTES)    00240813
TPMODEL  DS    C  UCBTBYT1             DEVICE MODEL BITS                00240913
TPOPTNS  DS    C  UCBTBYT2             DEVICE OPTIONS                   00240A13
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS (X'80' = TAPE)      00240B13
TPUNIT   DS    C  UCBTBYT4             DEVICE UNIT CODE                 00240C13
         DS    0D                      DOUBLEWORD ALIGNMENT FOR BUFFER  00240D13
BUFFER   DS    0CL32760                VBS PHYSICAL BLOCK I/O BUFFER    00241013
BLKSIZE  DS    H                       BDW: BLOCK LENGTH                00241112
         DS    H                       BDW: RESERVED (ZERO)             00241212
SMF2LEN  DS    H                       RDW: RECORD LENGTH (X'002A')     00241314
         DS    H                       RDW: SEGMENT DESCRIPTOR          00241412
SMF2FLG  DS    X                       SYSTEM INDICATOR FLAGS           00241512
SMF2RTY  DS    X                       RECORD TYPE ('02'X = HEADER)     00241612
SMF2TME  DS    XL4                     DUMP START TIME (0.01S BINARY)   00241712
SMF2DTE  DS    XL4                     DUMP START DATE (0CYYDDDF)       00241812
SMF2SID  DS    CL4                     SYSTEM IDENTIFICATION (SMF SID)  00241912
SMF3TME  DS    CL4                     DUMP END TIME (FROM TIME99)      00242015
SMF3DTE  DS    CL4                     DUMP END DATE (FROM TIME99)      00242115
SMFXTME  DS    CL4                     EARLIEST RECORD TIME (TIME1)     00242215
SMFXDTE  DS    CL4                     EARLIEST RECORD DATE (TIME1)     00242315
SMFXETME DS    CL4                     LATEST RECORD TIME (TIME98)      00242415
SMFXEDTE DS    CL4                     LATEST RECORD DATE (TIME98)      00242515
         ORG   BUFFER                  RESERVE FULL 32760-BYTE BUFFER   00243412
         DS    CL32760                                                  00243512
         ORG   *                       RESET LOCATION COUNTER           00244012
WORKLEN  EQU   *-WORKAREA              TOTAL 24-BIT WORKAREA LENGTH     00244113
*                                                                       00245012
         DCBD  DEVD=TA,DSORG=PS        IHADCB DSECT MAPPING             00250002
         END   SMFU3                                                    00260002
